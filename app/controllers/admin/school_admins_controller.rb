module Admin
  class SchoolAdminsController < ApplicationController
    before_action :require_admin

    def new
      @school = School.find(params[:school_id])
      @school_admin = User.new(role: :school_admin, school: @school)
    end

    def create
      @school = School.find(params[:school_id])
      @school_admin = User.new(school_admin_params.merge(role: :school_admin, school: @school))

      if @school_admin.save
        redirect_to admin_school_path(@school), notice: "School admin created successfully"
      else
        render :new, status: :unprocessable_entity
      end
    end

    private

    def school_admin_params
      params.require(:user).permit(:email, :password, :password_confirmation)
    end
  end
end
