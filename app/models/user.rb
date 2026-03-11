class User < ApplicationRecord
  USER_TYPES = %w[admin customer].freeze

  belongs_to :customer, optional: true

  validates :email, :password, :user_type, presence: true
  validates :email, uniqueness: true
  validates :user_type, inclusion: { in: USER_TYPES }
end