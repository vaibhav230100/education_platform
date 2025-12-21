module Admin
  class CoursesController < ApplicationController
    before_action :require_admin

    def index
      @courses = Course.all.order(created_at: :desc)
    end

    def show
      @course = Course.find(params[:id])
    end

    def new
      @course = Course.new
      @schools = School.all.order(:name)
    end

    def create
      @course = Course.new(course_params)

      if @course.save
        redirect_to admin_course_path(@course), notice: 'Course created successfully'
      else
        @schools = School.all.order(:name)
        render :new, status: :unprocessable_entity
      end
    end

    def edit
      @course = Course.find(params[:id])
      @schools = School.all.order(:name)
    end

    def update
      @course = Course.find(params[:id])

      if @course.update(course_params)
        redirect_to admin_course_path(@course), notice: 'Course updated successfully'
      else
        @schools = School.all.order(:name)
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @course = Course.find(params[:id])
      @course.destroy
      redirect_to admin_courses_path, notice: 'Course deleted successfully'
    end

    private

    def course_params
      params.require(:course).permit(:name, :description, :school_id)
    end
  end
end

