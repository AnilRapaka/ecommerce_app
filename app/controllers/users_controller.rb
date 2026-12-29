class UsersController < ApplicationController
  before_action :authenticate_user!, only: [ :index, :destroy ]

  def index
    @users = User.select(:id, :name, :email, :role, :active, :mobile_number)
    render json: { message: "list of users", users: @users }
  end

  def login
    @user = User.find_by(email: params[:email])
    if @user&.authenticate(params[:password])
      token = JsonWebToken.encode(@user.id)
      render json: {
        message: "login successful",
        token: token,
        user: @user.slice(:id, :name, :email, :role)
      }, status: :ok
    else
      render json: { message: "invalid email or password" }, status: :unauthorized
    end
  end
  def create
    @user = User.new(user_params)
    if @user.save
      render json: { message: "user created successfully", user: @user }, status: :created
    else
      render json: { errors: @user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @user = User.find(params[:id])
    if @user.destroy
      render json: { message: "user deleted successfully" }, status: :ok
    else
      render json: { errors: @user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.require(:user).permit(:name, :email, :password, :role, :active, :mobile_number)
  end
end
