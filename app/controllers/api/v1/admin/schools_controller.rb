module Api
  module V1
    module Admin
      class SchoolsController < Api::BaseController
        before_action :require_api_admin

        def index
          schools = School.all.order(created_at: :desc)
          render json: schools, status: :ok
        end

        def show
          school = School.find(params[:id])
          render json: school, status: :ok
        end

        def create
          school = School.new(school_params)

          if school.save
            render json: school, status: :created
          else
            render json: { errors: school.errors.full_messages }, status: :unprocessable_entity
          end
        end

        def update
          school = School.find(params[:id])

          if school.update(school_params)
            render json: school, status: :ok
          else
            render json: { errors: school.errors.full_messages }, status: :unprocessable_entity
          end
        end

        def destroy
          school = School.find(params[:id])
          school.destroy
          head :no_content
        end

        private

        def school_params
          params.require(:school).permit(:name, :address, :phone, :email)
        end
      end
    end
  end
end
