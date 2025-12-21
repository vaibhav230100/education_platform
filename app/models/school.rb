class School < ApplicationRecord
  has_many :school_admins, class_name: 'User', foreign_key: :school_id, dependent: :restrict_with_error
  has_many :courses, dependent: :destroy
  has_many :batches, through: :courses

  validates :name, presence: true
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }, allow_blank: true
end
