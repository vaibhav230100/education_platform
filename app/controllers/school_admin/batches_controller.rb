module SchoolAdmin
  class BatchesController < ApplicationController
    before_action :require_school_admin

    def new
      @course = current_user.school.courses.find(params[:course_id])
      @batch = @course.batches.build
    end

    def create
      @course = current_user.school.courses.find(params[:course_id])
      @batch = @course.batches.build(batch_params)

      if @batch.save
        redirect_to school_admin_course_path(@course), notice: "Batch created successfully"
      else
        render :new, status: :unprocessable_entity
      end
    end

    def show
      @batch = Batch.joins(:course)
                    .where(courses: { school_id: current_user.school.id })
                    .find(params[:id])
      @enrollments = @batch.enrollments.includes(:student).order(created_at: :desc)
    end

    private

    def batch_params
      params.require(:batch).permit(:name, :start_date, :end_date)
    end
  end
end
