require 'rails_helper'

RSpec.describe Course, type: :model do
  describe 'associations' do
    it { is_expected.to belong_to(:school) }
    it { is_expected.to have_many(:batches).dependent(:destroy) }
  end

  describe 'validations' do
    subject { build(:course) }

    it { is_expected.to validate_presence_of(:name) }
  end

  describe 'factory' do
    it 'has a valid factory' do
      course = build(:course)
      expect(course).to be_valid
    end

    it 'creates a course with valid attributes' do
      course = create(:course)

      expect(course.name).to be_present
      expect(course.school).to be_present
    end
  end

  describe 'cascading deletes' do
    let(:course) { create(:course) }
    let!(:batch) { create(:batch, course: course) }

    it 'destroys associated batches when course is destroyed' do
      expect { course.destroy }.to change(Batch, :count).by(-1)
    end
  end
end
