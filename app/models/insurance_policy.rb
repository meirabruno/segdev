class InsurancePolicy < ApplicationRecord
	belongs_to :user

  STATUS = %w[draft active desactive].freeze

  validates :number, presence: true
  validates :status, presence: true
  validates :status, inclusion: { in: STATUS }
end