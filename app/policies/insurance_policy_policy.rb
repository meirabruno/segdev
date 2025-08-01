class InsurancePolicyPolicy < ApplicationPolicy
  attr_reader :user

  def initialize(user, insurance_policy)
    @user = user
    @insurance_policy = insurance_policy
  end

  def update?
    user.admin?
  end

  def active?
    user.admin?
  end

  def inactive?
    user.admin?
  end

  def create?
    user.admin? || user.operator?
  end
end