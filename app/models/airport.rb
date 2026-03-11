class Airport < ApplicationRecord
  has_many :departing_flights, class_name: "Flight", foreign_key: :airport_from_id, inverse_of: :airport_from, dependent: :restrict_with_exception
  has_many :arriving_flights, class_name: "Flight", foreign_key: :airport_to_id, inverse_of: :airport_to, dependent: :restrict_with_exception

  validates :name, :country, presence: true
end