module SchoolAdmin
  class CoursesController < ApplicationController
    before_action :require_school_admin

    def index
      @courses = current_user.school.courses.includes(:batches).order(created_at: :desc)
    end

    def show
      @course = current_user.school.courses.find(params[:id])
      @batches = @course.batches.order(created_at: :desc)
    end

    def new
      @course = current_user.school.courses.build
    end

    def create
      @course = current_user.school.courses.build(course_params)

      if @course.save
        redirect_to school_admin_course_path(@course), notice: "Course created successfully"
      else
        render :new, status: :unprocessable_entity
      end
    end

    def destroy
      @course = current_user.school.courses.find(params[:id])
      @course.destroy
      redirect_to school_admin_courses_path, notice: 'Course deleted successfully'
    end

    private

    def course_params
      params.require(:course).permit(:name, :description)
    end
  end
end
