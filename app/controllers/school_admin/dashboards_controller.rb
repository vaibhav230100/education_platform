module SchoolAdmin
  class DashboardsController < ApplicationController
    before_action :require_school_admin

    def show
      @school = current_user.school
      @courses = @school.courses.includes(:batches)
      @pending_enrollments = Enrollment.joins(:batch)
                                       .where(batches: { course_id: @school.courses.ids })
                                       .pending
                                       .includes(:student, :batch)
    end
  end
end
