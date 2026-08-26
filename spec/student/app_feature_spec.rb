require 'rails_helper'

RSpec.describe 'Application feature specs', type: :feature do
  let(:user) { FactoryBot.create(:user) }
  let(:post_record) { FactoryBot.create(:post, user: user) }

  before do
    user
    post_record
  end

  describe 'User index page' do
    it 'displays all users' do
      visit users_path
      expect(page).to have_content('All Users')
      expect(page).to have_content(user.name)
    end
  end

  describe 'Post index page' do
    it 'displays all posts' do
      visit posts_path
      expect(page).to have_content('All Posts')
      expect(page).to have_content(post_record.title)
    end
  end

  describe 'Creating a new post' do
    it 'shows the new post form and submits successfully' do
      visit new_post_path
      fill_in 'Title', with: 'Feature Post'
      fill_in 'Body', with: 'Feature post body'
      select user.name, from: 'User'
      click_button 'Create Post'
      expect(page).to have_current_path(post_path(Post.last))
      expect(page).to have_content('Feature Post')
    end
  end
end
