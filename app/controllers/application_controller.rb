class ApplicationController < ActionController::API
  attr_reader :current_user

  private

  def authenticate_user!
    authorization = request.headers["Authorization"].to_s
    token = authorization[/\ABearer ([^\s]+)\z/, 1]
    raise JsonWebToken::InvalidToken unless token

    payload = JsonWebToken.decode(token)
    @current_user = User.find_by(id: payload.fetch("sub"))
    raise JsonWebToken::InvalidToken unless @current_user
  rescue JsonWebToken::InvalidToken, KeyError
    render json: { error: "Unauthorized" }, status: :unauthorized
  end
end
