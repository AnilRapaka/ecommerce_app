require "jwt"
require "securerandom"

module JsonWebToken
  ALGORITHM = "HS256"
  ISSUER = "ecommerce_app"
  AUDIENCE = "ecommerce_app_api"
  TOKEN_TTL = 15.minutes
  MAX_TOKEN_TTL = 1.hour.to_i
  CLOCK_SKEW = 30

  class InvalidToken < StandardError; end

  def self.encode(user_id, expires_in: TOKEN_TTL)
    ttl = expires_in.to_i
    raise ArgumentError, "expires_in must be between 1 second and 1 hour" unless (1..MAX_TOKEN_TTL).cover?(ttl)

    now = Time.current.to_i
    payload = {
      "sub" => Integer(user_id).to_s,
      "iat" => now,
      "exp" => now + ttl,
      "jti" => SecureRandom.uuid,
      "iss" => ISSUER,
      "aud" => AUDIENCE
    }

    JWT.encode(payload, signing_key, ALGORITHM)
  end

  def self.decode(token)
    payload, = JWT.decode(
      token,
      signing_key,
      true,
      algorithm: ALGORITHM,
      verify_expiration: true,
      required_claims: %w[sub iat exp jti iss aud],
      verify_iss: true,
      iss: ISSUER,
      verify_aud: true,
      aud: AUDIENCE
    )

    now = Time.current.to_i
    issued_at = payload["iat"]
    expires_at = payload["exp"]
    subject = payload["sub"]

    valid_claims = issued_at.is_a?(Integer) &&
      expires_at.is_a?(Integer) &&
      subject.is_a?(String) && subject.match?(/\A[1-9]\d*\z/) &&
      issued_at <= now + CLOCK_SKEW &&
      expires_at > issued_at &&
      expires_at - issued_at <= MAX_TOKEN_TTL

    raise InvalidToken, "Invalid or expired token" unless valid_claims

    payload
  rescue JWT::DecodeError, ArgumentError, TypeError
    raise InvalidToken, "Invalid or expired token"
  end

  def self.signing_key
    Rails.application.key_generator.generate_key("json_web_token/hmac-sha256", 64)
  end
  private_class_method :signing_key
end
