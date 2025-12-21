require 'rails_helper'

RSpec.describe 'Api::V1::Admin::Schools', type: :request do
  let(:admin) { create(:user, :admin) }
  let(:headers) { api_auth_headers(admin) }

  describe 'GET /api/v1/admin/schools' do
    let!(:school) { create(:school) }

    it 'returns all schools' do
      get '/api/v1/admin/schools', headers: headers
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)).to be_an(Array)
    end

    it 'returns unauthorized without token' do
      get '/api/v1/admin/schools'
      expect(response).to have_http_status(:unauthorized)
    end
  end

  describe 'POST /api/v1/admin/schools' do
    it 'creates a school' do
      params = { school: { name: 'New School' } }
      post '/api/v1/admin/schools', params: params, headers: headers
      expect(response).to have_http_status(:created)
    end
  end

  describe 'PATCH /api/v1/admin/schools/:id' do
    let(:school) { create(:school) }

    it 'updates a school' do
      params = { school: { name: 'Updated Name' } }
      patch "/api/v1/admin/schools/#{school.id}", params: params, headers: headers
      expect(response).to have_http_status(:ok)
    end
  end
end
