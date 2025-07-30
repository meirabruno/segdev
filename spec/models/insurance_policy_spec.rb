require 'rails_helper'

RSpec.describe InsurancePolicy, type: :model do

  describe 'validations' do
    it { should validate_presence_of(:number) }
    it { should validate_presence_of(:status) }
    it { should validate_inclusion_of(:status).in_array(InsurancePolicy::STATUS) }
  end

  describe 'associations' do
    it { should belong_to(:user) }
  end
end
