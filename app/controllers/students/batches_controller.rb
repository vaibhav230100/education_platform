module Students
  class BatchesController < ApplicationController
    before_action :require_student

    def index
      @batches = Batch.joins(:enrollments)
                      .where(enrollments: { student_id: current_user.id })
                      .distinct
                      .includes(course: :school)
                      .order(created_at: :desc)
    end

    def show
      @batch = Batch.joins(:enrollments)
                    .where(enrollments: { student_id: current_user.id, status: :approved })
                    .includes(course: :school)
                    .find(params[:id])
      @classmates = @batch.enrolled_students.where.not(id: current_user.id)
    end

    def new
      @batches = Batch.where.not(id: current_user.batches.ids).includes(course: :school).order(created_at: :desc)
    end

    def create
      @batch = Batch.find(params[:batch_id])
      @enrollment = current_user.enrollments.build(batch: @batch, status: :pending)

      if @enrollment.save
        redirect_to students_batches_path, notice: "Enrollment request submitted successfully"
      else
        @batches = Batch.where.not(id: current_user.batches.ids).includes(course: :school).order(created_at: :desc)
        flash.now[:alert] = @enrollment.errors.full_messages.join(", ")
        render :new, status: :unprocessable_entity
      end
    end
  end
end
