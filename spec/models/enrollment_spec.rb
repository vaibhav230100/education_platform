require 'rails_helper'

RSpec.describe Enrollment, type: :model do
  describe 'associations' do
    it { is_expected.to belong_to(:batch) }
    it { is_expected.to belong_to(:student).class_name('User') }
  end

  describe 'validations' do
    subject { create(:enrollment) }

    it { is_expected.to validate_uniqueness_of(:batch_id).scoped_to(:student_id).with_message('Student already enrolled or has a pending request') }

    it 'validates that the student has the student role' do
      enrollment = build(:enrollment, student: create(:user, :school_admin))
      expect(enrollment).not_to be_valid
      expect(enrollment.errors[:student]).to include('must be a student')
    end
  end

  describe 'enums' do
    it { is_expected.to define_enum_for(:status).with_values(pending: 0, approved: 1, denied: 2) }
  end

  describe 'scopes' do
    let!(:pending_enrollment) { create(:enrollment, :pending) }
    let!(:approved_enrollment) { create(:enrollment, :approved) }

    it 'returns pending enrollments' do
      pending = Enrollment.pending
      expect(pending).to include(pending_enrollment)
      expect(pending.map(&:status).uniq).to eq([ 'pending' ])
    end

    it 'returns approved enrollments' do
      approved = Enrollment.approved
      expect(approved).to include(approved_enrollment)
      expect(approved.map(&:status).uniq).to eq([ 'approved' ])
    end
  end

  describe '#approve!' do
    it 'updates the status to approved' do
      enrollment = create(:enrollment, :pending)
      enrollment.approve!
      expect(enrollment.status).to eq('approved')
    end
  end

  describe '#deny!' do
    it 'updates the status to denied' do
      enrollment = create(:enrollment, :pending)
      enrollment.deny!
      expect(enrollment.status).to eq('denied')
    end
  end
end
