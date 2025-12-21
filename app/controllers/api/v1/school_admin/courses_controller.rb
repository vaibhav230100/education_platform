module Api
  module V1
    module SchoolAdmin
      class CoursesController < Api::BaseController
        before_action :require_api_school_admin

        def index
          courses = current_api_user.school.courses.includes(:batches).order(created_at: :desc)
          render json: courses, include: :batches, status: :ok
        end

        def show
          course = current_api_user.school.courses.find(params[:id])
          render json: course, include: :batches, status: :ok
        end

        def create
          course = current_api_user.school.courses.build(course_params)

          if course.save
            render json: course, status: :created
          else
            render json: { errors: course.errors.full_messages }, status: :unprocessable_entity
          end
        end

        private

        def course_params
          params.require(:course).permit(:name, :description)
        end
      end
    end
  end
end
