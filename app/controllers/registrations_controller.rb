class RegistrationsController < ApplicationController
  skip_before_action :require_authentication, only: [ :new, :create ]

  before_action :redirect_if_authenticated, only: [ :new ]

  def new
    @user = User.new(role: :student)
  end

  def create
    @user = User.new(user_params.merge(role: :student))

    # Ensure role is always student, even if someone tries to manipulate params
    @user.role = :student

    if @user.save
      session[:user_id] = @user.id
      redirect_to students_batches_path, notice: "Account created successfully! You are now logged in."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def user_params
    # Only permit email and password - role is always set to student
    params.require(:user).permit(:email, :password, :password_confirmation)
  end

  def redirect_if_authenticated
    redirect_to dashboard_path if current_user
  end
end
