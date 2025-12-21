class DashboardsController < ApplicationController
  before_action :require_authentication

  def show
    case current_user.role
    when "admin"
      redirect_to admin_schools_path
    when "school_admin"
      redirect_to school_admin_dashboard_path
    when "student"
      redirect_to students_batches_path
    else
      redirect_to login_path
    end
  end
end
