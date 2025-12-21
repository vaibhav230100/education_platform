module Api
  module V1
    module SchoolAdmin
      class EnrollmentsController < Api::BaseController
        before_action :require_api_school_admin

        def update
          enrollment = Enrollment.joins(batch: :course)
                                 .where(courses: { school_id: current_api_user.school.id })
                                 .find(params[:id])

          case params[:action_type]
          when 'approve'
            enrollment.approve!
            render json: enrollment, status: :ok
          when 'deny'
            enrollment.deny!
            render json: enrollment, status: :ok
          else
            render json: { error: 'Invalid action_type. Use "approve" or "deny"' }, status: :unprocessable_entity
          end
        end
      end
    end
  end
end
