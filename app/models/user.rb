class User < ApplicationRecord
  has_secure_password

  enum :role, {
    admin: 0,
    school_admin: 1,
    student: 2
  }

  belongs_to :school, optional: true
  has_many :enrollments, foreign_key: :student_id, dependent: :destroy
  has_many :batches, through: :enrollments

  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :role, presence: true
  validates :school_id, presence: true, if: :school_admin?
  validates :school_id, absence: true, if: -> { admin? || student? }

  scope :school_admins, -> { where(role: :school_admin) }
  scope :students, -> { where(role: :student) }

  def generate_jwt_token
    payload = {
      user_id: id,
      email: email,
      role: role,
      exp: 24.hours.from_now.to_i
    }
    JWT.encode(payload, Rails.application.secret_key_base, 'HS256')
  end

  def self.from_jwt_token(token)
    decoded = JWT.decode(token, Rails.application.secret_key_base, true, algorithm: 'HS256')
    find(decoded[0]['user_id'])
  rescue JWT::DecodeError, ActiveRecord::RecordNotFound
    nil
  end
end
