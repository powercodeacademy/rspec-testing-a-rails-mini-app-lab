require "rails_helper"

RSpec.describe User, type: :model do
  let(:user) { FactoryBot.build(:user) }

  it { should have_many(:posts).dependent(:destroy) }

  it "validates presence of name" do
    user.name = nil

    expect(user).not_to be_valid
  end

  it "validates presence of email" do
    user.email = nil

    expect(user).not_to be_valid
  end
end