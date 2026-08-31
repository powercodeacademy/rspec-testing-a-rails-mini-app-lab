require "rails_helper"

RSpec.describe "App features", type: :feature do
  let(:user) { FactoryBot.create(:user, name: "Julian", email: "julian@example.com") }

  let(:post_record) do
    FactoryBot.create(:post, title: "RSpec Practice", body: "Learning RSpec", user: user)
  end

  it "shows users to a visitor" do
    user
    visit users_path

    expect(page).to have_content("Julian")
  end

  it "shows posts to a visitor" do
    post_record
    visit posts_path

    expect(page).to have_content("RSpec Practice")
  end
end