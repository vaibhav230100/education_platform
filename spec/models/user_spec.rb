require 'rails_helper'

RSpec.describe User, type: :model do
  describe 'associations' do
    it { is_expected.to belong_to(:school).optional }
    it { is_expected.to have_many(:enrollments).with_foreign_key(:student_id).dependent(:destroy) }
    it { is_expected.to have_many(:batches).through(:enrollments) }
  end

  describe 'validations' do
    subject { build(:user) }

    it { is_expected.to validate_presence_of(:email) }
    it { is_expected.to validate_uniqueness_of(:email) }
    it { is_expected.to validate_presence_of(:role) }
    it { is_expected.to allow_value('user@example.com').for(:email) }
    it { is_expected.not_to allow_value('invalid_email').for(:email) }

    context 'when user is a school admin' do
      let(:school) { create(:school) }
      subject { build(:user, :school_admin, school: school) }

      it 'requires a school_id' do
        subject.school = nil
        expect(subject).not_to be_valid
        expect(subject.errors[:school_id]).to include("can't be blank")
      end

      it 'is valid with a school' do
        expect(subject).to be_valid
      end
    end

    context 'when user is an admin' do
      subject { build(:user, :admin) }

      it 'must not have a school_id' do
        subject.school = create(:school)
        expect(subject).not_to be_valid
        expect(subject.errors[:school_id]).to include('must be blank')
      end

      it 'is valid without a school' do
        expect(subject).to be_valid
      end
    end

    context 'when user is a student' do
      subject { build(:user, :student) }

      it 'must not have a school_id' do
        subject.school = create(:school)
        expect(subject).not_to be_valid
        expect(subject.errors[:school_id]).to include('must be blank')
      end

      it 'is valid without a school' do
        expect(subject).to be_valid
      end
    end
  end

  describe 'enums' do
    it { is_expected.to define_enum_for(:role).with_values(admin: 0, school_admin: 1, student: 2) }
  end

  describe 'scopes' do
    let!(:admin) { create(:user, :admin) }
    let!(:school_admin) { create(:user, :school_admin) }
    let!(:student1) { create(:user, :student) }
    let!(:student2) { create(:user, :student) }

    describe '.school_admins' do
      it 'returns only school admins' do
        school_admins = User.school_admins
        expect(school_admins).to include(school_admin)
        expect(school_admins.map(&:role).uniq).to eq([ 'school_admin' ])
      end
    end

    describe '.students' do
      it 'returns only students' do
        students = User.students
        expect(students).to include(student1, student2)
        expect(students.map(&:role).uniq).to eq([ 'student' ])
      end
    end
  end

  describe '#generate_jwt_token' do
    let(:user) { create(:user, :student) }
    let(:token) { user.generate_jwt_token }

    it 'generates a valid JWT token' do
      expect(token).to be_present
      expect(token.split('.').size).to eq(3)
    end

    it 'includes user information in the payload' do
      decoded = JWT.decode(token, Rails.application.secret_key_base, true, algorithm: 'HS256')
      payload = decoded.first

      expect(payload['user_id']).to eq(user.id)
      expect(payload['email']).to eq(user.email)
      expect(payload['role']).to eq(user.role)
      expect(payload['exp']).to be_present
    end

    it 'sets expiration to 24 hours from now' do
      decoded = JWT.decode(token, Rails.application.secret_key_base, true, algorithm: 'HS256')
      exp_time = Time.at(decoded.first['exp'])

      expect(exp_time).to be_within(1.second).of(24.hours.from_now)
    end
  end

  describe '.from_jwt_token' do
    let(:user) { create(:user, :student) }

    context 'with a valid token' do
      let(:token) { user.generate_jwt_token }

      it 'returns the user' do
        expect(User.from_jwt_token(token)).to eq(user)
      end
    end

    context 'with an invalid token' do
      it 'returns nil for malformed token' do
        expect(User.from_jwt_token('invalid_token')).to be_nil
      end

      it 'returns nil for expired token' do
        payload = {
          user_id: user.id,
          email: user.email,
          role: user.role,
          exp: 1.hour.ago.to_i
        }
        expired_token = JWT.encode(payload, Rails.application.secret_key_base, 'HS256')

        expect(User.from_jwt_token(expired_token)).to be_nil
      end

      it 'returns nil for non-existent user' do
        payload = {
          user_id: 999999,
          email: 'nonexistent@example.com',
          role: 'student',
          exp: 24.hours.from_now.to_i
        }
        token = JWT.encode(payload, Rails.application.secret_key_base, 'HS256')

        expect(User.from_jwt_token(token)).to be_nil
      end
    end
  end

  describe 'password authentication' do
    let(:user) { create(:user, :student, password: 'secure_password123') }

    it 'authenticates with correct password' do
      expect(user.authenticate('secure_password123')).to eq(user)
    end

    it 'does not authenticate with incorrect password' do
      expect(user.authenticate('wrong_password')).to be_falsey
    end
  end
end
