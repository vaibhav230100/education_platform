module Api
  module V1
    module SchoolAdmin
      class BatchesController < Api::BaseController
        before_action :require_api_school_admin

        def create
          course = current_api_user.school.courses.find(params[:course_id])
          batch = course.batches.build(batch_params)

          if batch.save
            render json: batch, status: :created
          else
            render json: { errors: batch.errors.full_messages }, status: :unprocessable_entity
          end
        end

        def show
          batch = Batch.joins(:course)
                       .where(courses: { school_id: current_api_user.school.id })
                       .find(params[:id])
          render json: batch, include: [:enrollments, :students], status: :ok
        end

        private

        def batch_params
          params.require(:batch).permit(:name, :start_date, :end_date)
        end
      end
    end
  end
end
