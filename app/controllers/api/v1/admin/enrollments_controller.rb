module Api
  module V1
    module Admin
      class EnrollmentsController < Api::BaseController
        before_action :require_api_admin

        def index
          enrollments = Enrollment.all.order(created_at: :desc)
          render json: enrollments, status: :ok
        end

        def show
          enrollment = Enrollment.find(params[:id])
          render json: enrollment, status: :ok
        end

        def create
          enrollment = Enrollment.new(enrollment_params)

          if enrollment.save
            render json: enrollment, status: :created
          else
            render json: { errors: enrollment.errors.full_messages }, status: :unprocessable_entity
          end
        end

        def update
          enrollment = Enrollment.find(params[:id])

          if enrollment.update(enrollment_params)
            render json: enrollment, status: :ok
          else
            render json: { errors: enrollment.errors.full_messages }, status: :unprocessable_entity
          end
        end

        def destroy
          enrollment = Enrollment.find(params[:id])
          enrollment.destroy
          head :no_content
        end

        private

        def enrollment_params
          params.require(:enrollment).permit(:batch_id, :student_id, :status)
        end
      end
    end
  end
end

