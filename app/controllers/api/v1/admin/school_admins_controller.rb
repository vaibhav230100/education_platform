module Api
  module V1
    module Admin
      class SchoolAdminsController < Api::BaseController
        before_action :require_api_admin

        def create
          school = School.find(params[:school_id])
          school_admin = User.new(school_admin_params.merge(role: :school_admin, school: school))

          if school_admin.save
            render json: {
              id: school_admin.id,
              email: school_admin.email,
              role: school_admin.role,
              school_id: school_admin.school_id
            }, status: :created
          else
            render json: { errors: school_admin.errors.full_messages }, status: :unprocessable_entity
          end
        end

        private

        def school_admin_params
          params.require(:user).permit(:email, :password, :password_confirmation)
        end
      end
    end
  end
end
