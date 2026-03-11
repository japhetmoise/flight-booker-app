class Customer < ApplicationRecord
  has_many :flights, dependent: :restrict_with_exception
  has_many :bookings, dependent: :destroy
  has_one :user, dependent: :nullify

  validates :first_name, :last_name, :identification_number, presence: true
  validates :email, presence: true, uniqueness: true
  validates :identification_number, uniqueness: true
end