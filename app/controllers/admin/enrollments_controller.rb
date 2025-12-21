module Admin
  class EnrollmentsController < ApplicationController
    before_action :require_admin

    def index
      @enrollments = Enrollment.all.order(created_at: :desc)
    end

    def show
      @enrollment = Enrollment.find(params[:id])
    end

    def new
      @enrollment = Enrollment.new
      @batches = Batch.all.order(:name)
      @students = User.students.order(:email)
    end

    def create
      @enrollment = Enrollment.new(enrollment_params)

      if @enrollment.save
        redirect_to admin_enrollment_path(@enrollment), notice: 'Enrollment created successfully'
      else
        @batches = Batch.all.order(:name)
        @students = User.students.order(:email)
        render :new, status: :unprocessable_entity
      end
    end

    def edit
      @enrollment = Enrollment.find(params[:id])
      @batches = Batch.all.order(:name)
      @students = User.students.order(:email)
    end

    def update
      @enrollment = Enrollment.find(params[:id])

      if @enrollment.update(enrollment_params)
        redirect_to admin_enrollment_path(@enrollment), notice: 'Enrollment updated successfully'
      else
        @batches = Batch.all.order(:name)
        @students = User.students.order(:email)
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @enrollment = Enrollment.find(params[:id])
      @enrollment.destroy
      redirect_to admin_enrollments_path, notice: 'Enrollment deleted successfully'
    end

    private

    def enrollment_params
      params.require(:enrollment).permit(:batch_id, :student_id, :status)
    end
  end
end

