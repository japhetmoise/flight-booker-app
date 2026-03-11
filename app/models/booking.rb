class Booking < ApplicationRecord
  STATUSES = %w[pending processing paid cancelled failed].freeze

  belongs_to :customer
  belongs_to :flight

  validates :total_amount, numericality: { only_integer: true, greater_than: 0 }
  validates :status, inclusion: { in: STATUSES }
  validates :payment_method, presence: true
end