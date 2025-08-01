class InsurancePolicy < ApplicationRecord
	belongs_to :user

  STATUS = %w[draft active inactive].freeze

  validates :number, presence: true, length: { minimum: 12 }
  validates :status, presence: true
  validates :status, inclusion: { in: STATUS }

  def draft?
    status == 'draft'
  end

  def active?
    status == 'active'
  end

  def inactive?
    status == 'inactive'
  end
end