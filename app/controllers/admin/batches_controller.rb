module Admin
  class BatchesController < ApplicationController
    before_action :require_admin

    def index
      @batches = Batch.all.order(created_at: :desc)
    end

    def show
      @batch = Batch.find(params[:id])
    end

    def new
      @batch = Batch.new
      @courses = Course.all.order(:name)
    end

    def create
      @batch = Batch.new(batch_params)

      if @batch.save
        redirect_to admin_batch_path(@batch), notice: 'Batch created successfully'
      else
        @courses = Course.all.order(:name)
        render :new, status: :unprocessable_entity
      end
    end

    def edit
      @batch = Batch.find(params[:id])
      @courses = Course.all.order(:name)
    end

    def update
      @batch = Batch.find(params[:id])

      if @batch.update(batch_params)
        redirect_to admin_batch_path(@batch), notice: 'Batch updated successfully'
      else
        @courses = Course.all.order(:name)
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @batch = Batch.find(params[:id])
      @batch.destroy
      redirect_to admin_batches_path, notice: 'Batch deleted successfully'
    end

    private

    def batch_params
      params.require(:batch).permit(:name, :start_date, :end_date, :course_id)
    end
  end
end

