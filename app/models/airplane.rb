class Airplane < ApplicationRecord
  belongs_to :company
  has_many :flights, dependent: :restrict_with_exception

  validates :seats_number, numericality: { only_integer: true, greater_than: 0 }
  validates :model, presence: true
end