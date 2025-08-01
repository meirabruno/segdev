require 'rails_helper'

RSpec.describe InsurancePolicy, type: :model do

  describe 'validations' do
    it { should validate_presence_of(:number) }
    it { should validate_presence_of(:status) }
    it { should validate_inclusion_of(:status).in_array(InsurancePolicy::STATUS) }
    it { should validate_length_of(:number).is_at_least(12) }
  end

  describe 'associations' do
    it { should belong_to(:user) }
  end

  describe 'instance methods' do
    let(:insurance_policy_draft) { create(:insurance_policy) }
    let(:insurance_policy_active) { create(:insurance_policy, :active) }
    let(:insurance_policy_inactive) { create(:insurance_policy, :inactive) }

    describe 'inactive?' do
      it do
        expect(insurance_policy_draft.inactive?).to be false
        expect(insurance_policy_active.inactive?).to be false
        expect(insurance_policy_inactive.inactive?).to be true
      end
    end

    describe 'active?' do
      it do
        expect(insurance_policy_draft.active?).to be false
        expect(insurance_policy_active.active?).to be true
        expect(insurance_policy_inactive.active?).to be false
      end
    end

    describe 'draft?' do
      it do
        expect(insurance_policy_draft.draft?).to be true
        expect(insurance_policy_active.draft?).to be false
        expect(insurance_policy_inactive.draft?).to be false
      end
    end
  end
end
