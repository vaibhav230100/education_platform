class Enrollment < ApplicationRecord
  enum :status, {
    pending: 0,
    approved: 1,
    denied: 2
  }

  belongs_to :batch
  belongs_to :student, class_name: 'User'

  validates :batch_id, uniqueness: { scope: :student_id, message: 'Student already enrolled or has a pending request' }
  validate :student_is_student_role

  scope :pending, -> { where(status: :pending) }
  scope :approved, -> { where(status: :approved) }

  def approve!
    update!(status: :approved)
  end

  def deny!
    update!(status: :denied)
  end

  private

  def student_is_student_role
    errors.add(:student, 'must be a student') unless student&.student?
  end
end
