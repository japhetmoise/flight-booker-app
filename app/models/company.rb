class Company < ApplicationRecord
  has_many :airplanes, dependent: :restrict_with_exception

  validates :name, presence: true, uniqueness: true
end