module Authenticatable
  extend ActiveSupport::Concern

  included do
    helper_method :current_user
  end

  private

  def current_user
    @current_user ||= User.find(session[:user_id]) if session[:user_id]
  end

  def require_authentication
    redirect_to login_path, alert: "Please log in to continue" unless current_user
  end

  def require_admin
    require_authentication
    unless current_user&.admin?
      redirect_to root_path, alert: "Access denied. Admin only."
    end
  end

  def require_school_admin
    require_authentication
    unless current_user&.school_admin?
      redirect_to root_path, alert: "Access denied. School admin only."
    end
  end

  def require_student
    require_authentication
    unless current_user&.student?
      redirect_to root_path, alert: "Access denied. Student only."
    end
  end
end
