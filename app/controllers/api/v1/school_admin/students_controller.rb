module Api
  module V1
    module SchoolAdmin
      class StudentsController < Api::BaseController
        before_action :require_api_school_admin

        def create
          batch = Batch.joins(:course)
                       .where(courses: { school_id: current_api_user.school.id })
                       .find(params[:batch_id])

          student = User.find_or_initialize_by(email: student_params[:email], role: :student)

          if student.new_record?
            student.password = student_params[:password]
            student.password_confirmation = student_params[:password_confirmation]
            unless student.save
              return render json: { errors: student.errors.full_messages }, status: :unprocessable_entity
            end
          end

          enrollment = batch.enrollments.build(student: student, status: :approved)

          if enrollment.save
            render json: enrollment, status: :created
          else
            render json: { errors: enrollment.errors.full_messages }, status: :unprocessable_entity
          end
        end

        private

        def student_params
          params.require(:user).permit(:email, :password, :password_confirmation)
        end
      end
    end
  end
end
