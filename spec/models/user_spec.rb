require 'rails_helper'

RSpec.describe User, type: :model do

  describe 'validations' do
    it { should validate_presence_of(:name) }
    it { should validate_presence_of(:role) }
    it { should validate_inclusion_of(:role).in_array(User::ROLES) }
  end

  describe 'associations' do
    it { should have_many(:insurance_policies) }
  end

  describe 'instance methods' do
    let(:user) { create(:user) }
    let(:operator) { create(:user, :operator) }
    let(:admin) { create(:user, :admin) }

    describe 'user?' do
      it do
        expect(user.user?).to be true
        expect(operator.user?).to be false
        expect(admin.user?).to be false
      end
    end

    describe 'operator?' do
      it do
        expect(user.operator?).to be false
        expect(operator.operator?).to be true
        expect(admin.operator?).to be false
      end
    end

    describe 'admin?' do
      it do
        expect(user.admin?).to be false
        expect(operator.admin?).to be false
        expect(admin.admin?).to be true
      end
    end
  end
end
