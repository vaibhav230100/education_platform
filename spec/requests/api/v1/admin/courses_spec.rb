require 'rails_helper'

RSpec.describe 'Api::V1::Admin::Courses', type: :request do
  let(:admin) { create(:user, :admin) }
  let(:headers) { api_auth_headers(admin) }
  let(:school) { create(:school) }

  describe 'GET /api/v1/admin/courses' do
    it 'returns all courses' do
      get '/api/v1/admin/courses', headers: headers
      expect(response).to have_http_status(:ok)
    end
  end

  describe 'POST /api/v1/admin/courses' do
    it 'creates a course' do
      params = { course: { name: 'New Course', school_id: school.id } }
      post '/api/v1/admin/courses', params: params, headers: headers
      expect(response).to have_http_status(:created)
    end
  end

  describe 'PATCH /api/v1/admin/courses/:id' do
    let(:course) { create(:course) }

    it 'updates a course' do
      params = { course: { name: 'Updated Name' } }
      patch "/api/v1/admin/courses/#{course.id}", params: params, headers: headers
      expect(response).to have_http_status(:ok)
    end
  end
end

