# spec/student/app_feature_spec.rb
# Write your feature spec(s) here. This should test user-facing behavior using Capybara.

# Use describe and it blocks as shown in the lessons.
RSpec.describe 'App Features', type: :system do

  describe 'Sign up' do
    it 'allows user to sign up' do
      visit '/users/new'
      fill_in 'Name', with: 'Leem'
      fill_in 'Email', with: 'fake@test.com'
      click_button 'Create User'
      expect(page).to have_content('Name: Leem')
    end

    it 'rejects a bad sign up' do
      visit '/users/new'
      fill_in 'Name', with: 'Leem'
      click_button 'Create User'
      expect(page.status_code).to eq(422)
    end
  end

  describe 'Viewing a post' do
    let(:user1) { User.create!(name: 'user1', email: 'test@fake.com') }
    let(:user2) { User.create!(name: 'user2', email: 'fake@mail.co') }
    let(:post1) { FactoryBot.create(:post, title: 'post1', user: user1) }
    let(:post2) { FactoryBot.create(:post, title: 'post2', user: user2) }

    it 'views a specific post' do
      post1
      post2

      visit '/posts'
      click_link 'Show', href: post_path(post2)

      expect(page).to have_content('post2')
      expect(page).not_to have_content('post1')
    end
  end
end
