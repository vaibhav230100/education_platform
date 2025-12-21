module SchoolAdmin
  class SchoolsController < ApplicationController
    before_action :require_school_admin

    def edit
      @school = current_user.school
    end

    def update
      @school = current_user.school

      if @school.update(school_params)
        redirect_to school_admin_dashboard_path, notice: "School information updated successfully"
      else
        render :edit, status: :unprocessable_entity
      end
    end

    private

    def school_params
      params.require(:school).permit(:name, :address, :phone, :email)
    end
  end
end
