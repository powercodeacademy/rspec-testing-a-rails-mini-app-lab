require 'rails_helper'

RSpec.describe 'App features', type: :feature do
  let(:user) { FactoryBot.create(:user, name: 'Test User', email: 'test@example.com') }
  let(:post) { FactoryBot.create(:post, title: 'Test Post', body: 'Test Body', user: user) }

  it 'shows users on the users index page' do
    user

    visit users_path

    expect(page).to have_content('Test User')
    expect(page).to have_content('test@example.com')
  end

  it 'shows posts on the posts index page' do
    post

    visit posts_path

    expect(page).to have_content('Test Post')
    expect(page).to have_content('Test Body')
  end
end
