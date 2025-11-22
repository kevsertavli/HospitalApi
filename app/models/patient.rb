class Patient < ApplicationRecord
  has_many :appointments, dependent: :destroy
  has_many :doctors, through: :appointments

  validates :name, presence: true
  # Email is optional in new requirements, but good to keep if present
  validates :email, uniqueness: true, allow_nil: true
end
