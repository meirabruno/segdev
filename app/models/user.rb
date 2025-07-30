class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  ROLES = %w[admin operator user].freeze

  validates :name, presence: true
  validates :role, presence: true
  validates :role, inclusion: { in: ROLES }

  has_many :insurance_policies
end
