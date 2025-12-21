module Api
  module V1
    module Students
      class BatchesController < Api::BaseController
        before_action :require_api_student

        def index
          batches = Batch.joins(:enrollments)
                         .where(enrollments: { student_id: current_api_user.id })
                         .distinct
                         .includes(:course)
                         .order(created_at: :desc)
          render json: batches, include: :course, status: :ok
        end

        def show
          batch = Batch.joins(:enrollments)
                       .where(enrollments: { student_id: current_api_user.id, status: :approved })
                       .find(params[:id])
          classmates = batch.enrolled_students.where.not(id: current_api_user.id)

          render json: {
            batch: batch,
            classmates: classmates.map { |s| { id: s.id, email: s.email } }
          }, status: :ok
        end

        def create
          batch = Batch.find(params[:batch_id])
          enrollment = current_api_user.enrollments.build(batch: batch, status: :pending)

          if enrollment.save
            render json: enrollment, status: :created
          else
            render json: { errors: enrollment.errors.full_messages }, status: :unprocessable_entity
          end
        end
      end
    end
  end
end
