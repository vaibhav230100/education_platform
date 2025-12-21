require 'rails_helper'

RSpec.describe School, type: :model do
  describe 'associations' do
    it { is_expected.to have_many(:school_admins).class_name('User').with_foreign_key(:school_id).dependent(:restrict_with_error) }
    it { is_expected.to have_many(:courses).dependent(:destroy) }
    it { is_expected.to have_many(:batches).through(:courses) }
  end

  describe 'validations' do
    subject { build(:school) }

    it { is_expected.to validate_presence_of(:name) }

    context 'email validation' do
      it { is_expected.to allow_value('school@example.com').for(:email) }
      it { is_expected.to allow_value('').for(:email) }
      it { is_expected.to allow_value(nil).for(:email) }
      it { is_expected.not_to allow_value('invalid_email').for(:email) }
      it { is_expected.not_to allow_value('missing@').for(:email) }
    end
  end

  describe 'factory' do
    it 'has a valid factory' do
      school = build(:school)
      expect(school).to be_valid
    end

    it 'creates a school with all attributes' do
      school = create(:school)

      expect(school.name).to be_present
      expect(school.email).to be_present
      expect(school.address).to be_present
      expect(school.phone).to be_present
    end
  end

  describe 'dependent restrictions' do
    let(:school) { create(:school) }
    let!(:school_admin) { create(:user, :school_admin, school: school) }

    it 'cannot be destroyed when it has associated school admins' do
      expect { school.destroy }.not_to change(School, :count)
      expect(school.errors.full_messages).to be_present
    end

    it 'can be destroyed after removing school admins' do
      school_admin.destroy
      expect { school.destroy }.to change(School, :count).by(-1)
    end
  end

  describe 'cascading deletes' do
    let(:school) { create(:school) }
    let!(:course) { create(:course, school: school) }

    before do
      # Remove school admins to allow deletion
      school.school_admins.destroy_all
    end

    it 'destroys associated courses when school is destroyed' do
      expect { school.destroy }.to change(Course, :count).by(-1)
    end
  end
end
