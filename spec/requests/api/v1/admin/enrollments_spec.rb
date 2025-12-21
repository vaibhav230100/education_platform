require 'rails_helper'

RSpec.describe 'Api::V1::Admin::Enrollments', type: :request do
  let(:admin) { create(:user, :admin) }
  let(:headers) { api_auth_headers(admin) }
  let(:batch) { create(:batch) }
  let(:student) { create(:user, :student) }

  describe 'GET /api/v1/admin/enrollments' do
    it 'returns all enrollments' do
      get '/api/v1/admin/enrollments', headers: headers
      expect(response).to have_http_status(:ok)
    end
  end

  describe 'POST /api/v1/admin/enrollments' do
    it 'creates an enrollment' do
      params = { enrollment: { batch_id: batch.id, student_id: student.id, status: 'approved' } }
      post '/api/v1/admin/enrollments', params: params, headers: headers
      expect(response).to have_http_status(:created)
    end
  end

  describe 'PATCH /api/v1/admin/enrollments/:id' do
    let(:enrollment) { create(:enrollment) }

    it 'updates an enrollment' do
      params = { enrollment: { status: 'approved' } }
      patch "/api/v1/admin/enrollments/#{enrollment.id}", params: params, headers: headers
      expect(response).to have_http_status(:ok)
    end
  end
end

