class User < ApplicationRecord
  has_one :seller_profile, dependent: :destroy
  has_secure_password
  validates :name, presence: true
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP, message: "must be a valid email address" }
  validates :mobile_number, presence: true, uniqueness: true, format: { with: /\A\d{10}\z/, message: "must be a valid 10-digit number" }
  validates :password, presence: true, length: { minimum: 6 }
  enum :role, { customer: 0, admin: 1, vendor: 2 }
end
