module SchoolAdmin
  class EnrollmentsController < ApplicationController
    before_action :require_school_admin

    def update
      @enrollment = Enrollment.joins(batch: :course)
                              .where(courses: { school_id: current_user.school.id })
                              .find(params[:id])

      case params[:action_type]
      when "approve"
        @enrollment.approve!
        redirect_to school_admin_course_batch_path(@enrollment.batch.course, @enrollment.batch), notice: "Enrollment approved"
      when "deny"
        @enrollment.deny!
        redirect_to school_admin_course_batch_path(@enrollment.batch.course, @enrollment.batch), notice: "Enrollment denied"
      else
        redirect_to school_admin_course_batch_path(@enrollment.batch.course, @enrollment.batch), alert: "Invalid action"
      end
    end
  end
end
