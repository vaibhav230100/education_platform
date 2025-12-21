require 'rails_helper'

RSpec.describe 'Api::V1::Auth', type: :request do
  let(:user) { create(:user, :student, email: 'test@example.com', password: 'password123') }

  describe 'POST /api/v1/auth/login' do
    it 'returns token on valid login' do
      post '/api/v1/auth/login', params: { email: user.email, password: 'password123' }
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)['token']).to be_present
    end

    it 'returns unauthorized on invalid credentials' do
      post '/api/v1/auth/login', params: { email: user.email, password: 'wrong' }
      expect(response).to have_http_status(:unauthorized)
    end
  end

  describe 'GET /api/v1/auth/me' do
    it 'returns current user info' do
      headers = api_auth_headers(user)
      get '/api/v1/auth/me', headers: headers
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)['email']).to eq(user.email)
    end

    it 'returns unauthorized without token' do
      get '/api/v1/auth/me'
      expect(response).to have_http_status(:unauthorized)
    end
  end
end

