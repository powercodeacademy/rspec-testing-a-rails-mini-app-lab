# frozen_string_literal: true

# frozen_string_literal: true

RSpec.describe "User and Post features", type: :feature do
  let(:user) { FactoryBot.create(:user, name: "Ada Lovelace", email: "ada@example.com") }

  before { user }

  it "shows the list of users" do
    visit users_path
    expect(page).to have_content("All Users")
    expect(page).to have_content("Ada Lovelace")
  end

  it "allows creating a new user" do
    visit new_user_path
    fill_in "Name", with: "Grace Hopper"
    fill_in "Email", with: "grace@example.com"
    click_button "Create User"
    expect(page).to have_content("Grace Hopper")
  end

  it "shows the list of posts" do
    FactoryBot.create(:post, user: user, title: "Hello World")
    visit posts_path
    expect(page).to have_content("All Posts")
    expect(page).to have_content("Hello World")
  end

  it "allows creating a new post" do
    visit new_post_path
    fill_in "Title", with: "My First Post"
    fill_in "Body", with: "This is the body of my first post."
    select user.name, from: "User"
    click_button "Create Post"
    expect(page).to have_content("My First Post")
  end
end
