module SchoolAdmin
  class StudentsController < ApplicationController
    before_action :require_school_admin

    def new
      @batch = Batch.joins(:course)
                    .where(courses: { school_id: current_user.school.id })
                    .find(params[:batch_id])
      @student = User.new(role: :student)
    end

    def create
      @batch = Batch.joins(:course)
                    .where(courses: { school_id: current_user.school.id })
                    .find(params[:batch_id])

      @student = User.find_or_initialize_by(email: student_params[:email], role: :student)

      if @student.new_record?
        @student.password = student_params[:password]
        @student.password_confirmation = student_params[:password_confirmation]
        return render :new, status: :unprocessable_entity unless @student.save
      end

      @enrollment = @batch.enrollments.build(student: @student, status: :approved)

      if @enrollment.save
        redirect_to school_admin_course_batch_path(@batch.course, @batch), notice: "Student added successfully"
      else
        @student = User.new(role: :student)
        flash.now[:alert] = @enrollment.errors.full_messages.join(", ")
        render :new, status: :unprocessable_entity
      end
    end

    private

    def student_params
      params.require(:user).permit(:email, :password, :password_confirmation)
    end
  end
end
