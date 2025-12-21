require 'rails_helper'

RSpec.describe 'Api::V1::SchoolAdmin::Courses', type: :request do
  let(:school) { create(:school) }
  let(:school_admin) { create(:user, :school_admin, school: school) }
  let(:headers) { api_auth_headers(school_admin) }

  describe 'GET /api/v1/school_admin/courses' do
    it 'returns courses for the school' do
      get '/api/v1/school_admin/courses', headers: headers
      expect(response).to have_http_status(:ok)
    end

    it 'returns unauthorized without token' do
      get '/api/v1/school_admin/courses'
      expect(response).to have_http_status(:unauthorized)
    end
  end

  describe 'POST /api/v1/school_admin/courses' do
    it 'creates a course' do
      params = { course: { name: 'New Course' } }
      post '/api/v1/school_admin/courses', params: params, headers: headers
      expect(response).to have_http_status(:created)
    end
  end
end
