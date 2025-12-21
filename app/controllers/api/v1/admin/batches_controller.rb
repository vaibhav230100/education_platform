module Api
  module V1
    module Admin
      class BatchesController < Api::BaseController
        before_action :require_api_admin

        def index
          batches = Batch.all.order(created_at: :desc)
          render json: batches, status: :ok
        end

        def show
          batch = Batch.find(params[:id])
          render json: batch, status: :ok
        end

        def create
          batch = Batch.new(batch_params)

          if batch.save
            render json: batch, status: :created
          else
            render json: { errors: batch.errors.full_messages }, status: :unprocessable_entity
          end
        end

        def update
          batch = Batch.find(params[:id])

          if batch.update(batch_params)
            render json: batch, status: :ok
          else
            render json: { errors: batch.errors.full_messages }, status: :unprocessable_entity
          end
        end

        def destroy
          batch = Batch.find(params[:id])
          batch.destroy
          head :no_content
        end

        private

        def batch_params
          params.require(:batch).permit(:name, :start_date, :end_date, :course_id)
        end
      end
    end
  end
end

