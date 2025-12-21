module Api
  module V1
    module Admin
      class CoursesController < Api::BaseController
        before_action :require_api_admin

        def index
          courses = Course.all.order(created_at: :desc)
          render json: courses, status: :ok
        end

        def show
          course = Course.find(params[:id])
          render json: course, status: :ok
        end

        def create
          course = Course.new(course_params)

          if course.save
            render json: course, status: :created
          else
            render json: { errors: course.errors.full_messages }, status: :unprocessable_entity
          end
        end

        def update
          course = Course.find(params[:id])

          if course.update(course_params)
            render json: course, status: :ok
          else
            render json: { errors: course.errors.full_messages }, status: :unprocessable_entity
          end
        end

        def destroy
          course = Course.find(params[:id])
          course.destroy
          head :no_content
        end

        private

        def course_params
          params.require(:course).permit(:name, :description, :school_id)
        end
      end
    end
  end
end

