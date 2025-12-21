require 'rails_helper'

RSpec.describe Batch, type: :model do
  describe 'associations' do
    it { is_expected.to belong_to(:course) }
    it { is_expected.to have_many(:enrollments).dependent(:destroy) }
    it { is_expected.to have_many(:students).through(:enrollments).source(:student) }
  end

  describe 'validations' do
    subject { build(:batch) }

    it { is_expected.to validate_presence_of(:name) }
    it { is_expected.to validate_presence_of(:start_date) }
    it { is_expected.to validate_presence_of(:end_date) }

    context 'date validations' do
      it 'is valid when end_date is after start_date' do
        batch = build(:batch, start_date: Date.current, end_date: 6.months.from_now)
        expect(batch).to be_valid
      end

      it 'is invalid when end_date is before start_date' do
        batch = build(:batch, start_date: Date.current, end_date: 1.month.ago)
        expect(batch).not_to be_valid
        expect(batch.errors[:end_date]).to include('must be after start date')
      end

      it 'allows end_date to equal start_date' do
        date = Date.current
        batch = build(:batch, start_date: date, end_date: date)
        expect(batch).to be_valid
      end
    end
  end

  describe 'factory' do
    it 'has a valid factory' do
      batch = build(:batch)
      expect(batch).to be_valid
    end

    it 'creates a batch with valid attributes' do
      batch = create(:batch)

      expect(batch.name).to be_present
      expect(batch.start_date).to be_present
      expect(batch.end_date).to be_present
      expect(batch.course).to be_present
      expect(batch.end_date).to be > batch.start_date
    end
  end

  describe 'traits' do
    describe ':past' do
      it 'creates a batch with past dates' do
        batch = create(:batch, :past)

        expect(batch.start_date).to be < Date.current
        expect(batch.end_date).to be < Date.current
        expect(batch.end_date).to be > batch.start_date
      end
    end

    describe ':future' do
      it 'creates a batch with future dates' do
        batch = create(:batch, :future)

        expect(batch.start_date).to be > Date.current
        expect(batch.end_date).to be > Date.current
        expect(batch.end_date).to be > batch.start_date
      end
    end

    describe ':with_students' do
      it 'creates a batch with enrolled students' do
        batch = create(:batch, :with_students, students_count: 5)

        expect(batch.enrollments.count).to eq(5)
        expect(batch.enrollments.all?(&:approved?)).to be true
      end
    end
  end

  describe '#enrolled_students' do
    let(:batch) { create(:batch) }
    let!(:approved_enrollment) { create(:enrollment, :approved, batch: batch) }
    let!(:pending_enrollment) { create(:enrollment, :pending, batch: batch) }
    let!(:denied_enrollment) { create(:enrollment, :denied, batch: batch) }

    it 'returns only students with approved enrollments' do
      enrolled = batch.enrolled_students

      expect(enrolled).to include(approved_enrollment.student)
      expect(enrolled).not_to include(pending_enrollment.student)
      expect(enrolled).not_to include(denied_enrollment.student)
    end

    it 'returns distinct students' do
      # Even if there's somehow duplicate data, ensure distinct results
      expect(batch.enrolled_students.count).to eq(batch.enrolled_students.distinct.count)
    end
  end

  describe 'cascading deletes' do
    let(:batch) { create(:batch) }
    let!(:enrollment) { create(:enrollment, batch: batch) }

    it 'destroys associated enrollments when batch is destroyed' do
      expect { batch.destroy }.to change(Enrollment, :count).by(-1)
    end
  end
end
