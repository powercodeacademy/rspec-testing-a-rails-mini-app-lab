# spec/student/app_feature_spec.rb
# Write your feature spec(s) here. This should test user-facing behavior using Capybara.
RSpec.describe 'Posts API', type: :request do
  describe 'GET/posts' do
    it 'returns list of posts' do
      user = FactoryBot.create(:user, email: 'user@example.com')
      FactoryBot.create(:post, user: user)
      FactoryBot.create(:post, user: user)

      get '/posts'

      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body).size).to eq(2)
    end
  end

  describe 'PATCH /posts/:id' do
    let(:user) { FactoryBot.create(:user, email: 'user@example.com') }
    let(:post_record) { FactoryBot.create(:post, title: 'Scrappy Doo', body: 'Zombie Island', user: user) }

    it 'updates a posts' do
      patch "/posts/#{post_record.id}", params: { post: { title: 'Scooby Doo' } }
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)['title']).to eq('Scooby Doo')
    end
  end
end

RSpec.describe 'User Signup', type: :system do
  it 'allows a user to sign up' do
    user = FactoryBot.create(:user)
    visit new_user_path
    fill_in 'user_name', with: 'Shaggy'
    fill_in 'user_email', with: 'shaggy@example.com'
    click_button 'Sign Up'
    expect(page).to have_content('User Details')
    expect(page).to have_content('Shaggy')
    expect(page).to have_content('shaggy@example.com')
  end

  it 'displays the signup from content' do
    visit new_user_path
    expect(page).to have_content('Name')
    expect(page).to have_content('Email')
  end
end

# Use describe and it blocks as shown in the lessons.
