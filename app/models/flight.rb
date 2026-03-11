class Flight < ApplicationRecord
  belongs_to :airport_from, class_name: "Airport", inverse_of: :departing_flights
  belongs_to :airport_to, class_name: "Airport", inverse_of: :arriving_flights
  belongs_to :customer
  belongs_to :airplane

  validates :departure_time, :arrival_time, presence: true
  validate :arrival_after_departure
  validate :different_airports

  private

  def arrival_after_departure
    return if departure_time.blank? || arrival_time.blank?
    return if arrival_time > departure_time

    errors.add(:arrival_time, "must be after departure time")
  end

  def different_airports
    return if airport_from_id.blank? || airport_to_id.blank?
    return unless airport_from_id == airport_to_id

    errors.add(:airport_to_id, "must be different from airport_from_id")
  end
end