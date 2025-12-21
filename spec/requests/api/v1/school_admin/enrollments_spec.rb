require 'rails_helper'

RSpec.describe 'Api::V1::SchoolAdmin::Enrollments', type: :request do
  let(:school) { create(:school) }
  let(:school_admin) { create(:user, :school_admin, school: school) }
  let(:course) { create(:course, school: school) }
  let(:batch) { create(:batch, course: course) }
  let(:enrollment) { create(:enrollment, :pending, batch: batch) }
  let(:headers) { api_auth_headers(school_admin) }

  describe 'PATCH /api/v1/school_admin/courses/:course_id/batches/:batch_id/enrollments/:id' do
    it 'approves enrollment' do
      patch "/api/v1/school_admin/courses/#{course.id}/batches/#{batch.id}/enrollments/#{enrollment.id}",
            params: { action_type: 'approve' },
            headers: headers
      expect(response).to have_http_status(:ok)
      expect(enrollment.reload.status).to eq('approved')
    end

    it 'denies enrollment' do
      patch "/api/v1/school_admin/courses/#{course.id}/batches/#{batch.id}/enrollments/#{enrollment.id}",
            params: { action_type: 'deny' },
            headers: headers
      expect(response).to have_http_status(:ok)
      expect(enrollment.reload.status).to eq('denied')
    end

    it 'returns unauthorized without token' do
      patch "/api/v1/school_admin/courses/#{course.id}/batches/#{batch.id}/enrollments/#{enrollment.id}",
            params: { action_type: 'approve' }
      expect(response).to have_http_status(:unauthorized)
    end
  end
end
