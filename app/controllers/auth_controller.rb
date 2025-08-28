# app/controllers/auth_controller.rb
class AuthController < ApplicationController
  # Skip authorization for signup/login actions
  skip_before_action :authorize_request, only: [:new, :signup, :login_form, :login]

  # GET /signup
  def new
    @user = User.new
  end

  # GET /login
  def login_form
    # simple login form
  end

  # POST /signup
  def signup
    user = User.new(user_params)
    if user.save
      render json: { message: "User created successfully", user: user }, status: :created
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # POST /login
  def login
    user = User.find_by(email: params[:email])
    if user&.authenticate(params[:password])
      payload = { user_id: user.id }
      token = JWT.encode(payload, Rails.application.secret_key_base, 'HS256')
      render json: { token: token, user: user }, status: :ok
    else
      render json: { errors: "Invalid email or password" }, status: :unauthorized
    end
  end

  private

  def user_params
    params.require(:user).permit(:name, :email, :password, :image)
  end
end
