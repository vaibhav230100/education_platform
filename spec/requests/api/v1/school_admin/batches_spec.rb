require 'rails_helper'

RSpec.describe 'Api::V1::SchoolAdmin::Batches', type: :request do
  let(:school) { create(:school) }
  let(:school_admin) { create(:user, :school_admin, school: school) }
  let(:course) { create(:course, school: school) }
  let(:headers) { api_auth_headers(school_admin) }

  describe 'POST /api/v1/school_admin/courses/:course_id/batches' do
    it 'creates a batch' do
      params = { batch: { name: 'New Batch', start_date: Date.current, end_date: 1.month.from_now } }
      post "/api/v1/school_admin/courses/#{course.id}/batches", params: params, headers: headers
      expect(response).to have_http_status(:created)
    end

    it 'returns unauthorized without token' do
      params = { batch: { name: 'New Batch', start_date: Date.current, end_date: 1.month.from_now } }
      post "/api/v1/school_admin/courses/#{course.id}/batches", params: params
      expect(response).to have_http_status(:unauthorized)
    end
  end
end
