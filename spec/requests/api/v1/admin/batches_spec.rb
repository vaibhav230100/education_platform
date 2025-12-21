require 'rails_helper'

RSpec.describe 'Api::V1::Admin::Batches', type: :request do
  let(:admin) { create(:user, :admin) }
  let(:headers) { api_auth_headers(admin) }
  let(:course) { create(:course) }

  describe 'GET /api/v1/admin/batches' do
    it 'returns all batches' do
      get '/api/v1/admin/batches', headers: headers
      expect(response).to have_http_status(:ok)
    end
  end

  describe 'POST /api/v1/admin/batches' do
    it 'creates a batch' do
      params = { batch: { name: 'New Batch', start_date: Date.current, end_date: 1.month.from_now, course_id: course.id } }
      post '/api/v1/admin/batches', params: params, headers: headers
      expect(response).to have_http_status(:created)
    end
  end

  describe 'PATCH /api/v1/admin/batches/:id' do
    let(:batch) { create(:batch) }

    it 'updates a batch' do
      params = { batch: { name: 'Updated Name' } }
      patch "/api/v1/admin/batches/#{batch.id}", params: params, headers: headers
      expect(response).to have_http_status(:ok)
    end
  end
end

