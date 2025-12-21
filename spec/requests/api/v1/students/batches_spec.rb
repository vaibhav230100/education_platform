require 'rails_helper'

RSpec.describe 'Api::V1::Students::Batches', type: :request do
  let(:student) { create(:user, :student) }
  let(:headers) { api_auth_headers(student) }
  let(:batch) { create(:batch) }

  describe 'GET /api/v1/students/batches' do
    it 'returns batches for the student' do
      create(:enrollment, student: student, batch: batch)
      get '/api/v1/students/batches', headers: headers
      expect(response).to have_http_status(:ok)
    end

    it 'returns unauthorized without token' do
      get '/api/v1/students/batches'
      expect(response).to have_http_status(:unauthorized)
    end
  end

  describe 'POST /api/v1/students/batches' do
    it 'creates enrollment request' do
      params = { batch_id: batch.id }
      post '/api/v1/students/batches', params: params, headers: headers
      expect(response).to have_http_status(:created)
    end
  end
end

