module Admin
  class SchoolsController < ApplicationController
    before_action :require_admin

    def index
      @schools = School.all.order(created_at: :desc)
    end

    def show
      @school = School.find(params[:id])
      @school_admins = @school.school_admins
    end

    def new
      @school = School.new
    end

    def create
      @school = School.new(school_params)

      if @school.save
        redirect_to admin_school_path(@school), notice: "School created successfully"
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
      @school = School.find(params[:id])
    end

    def update
      @school = School.find(params[:id])

      if @school.update(school_params)
        redirect_to admin_school_path(@school), notice: "School updated successfully"
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @school = School.find(params[:id])
      @school.destroy
      redirect_to admin_schools_path, notice: 'School deleted successfully'
    end

    private

    def school_params
      params.require(:school).permit(:name, :address, :phone, :email)
    end
  end
end
