# spec/student/app_feature_spec.rb
# Write your feature spec(s) here. This should test user-facing behavior using Capybara.
RSpec.describe 'Posts API', type: :request do
  describe 'GET/posts' do
  it 'returns list of posts' do
    user = FactoryBot.build(:user)
    FactoryBot.create(:post, user: user)
    FactoryBot.create(:post, user: user)

    get '/posts'

    expect(response).to have_http_status(:ok)
    expect(JSON.parse(response.body).size).to eq(2)
  end
end

RSpec.describe 'User Signup', type: :system do
  it 'allows a user to sign up' do
    user = FactoryBot.build(:user)
    visit '/posts/new'
    fill_in 'Username', with: 'Shaggy'
    fill_in 'Email', with: 'Shaggy@example.com'
    fill_in 'Password', with: 'password123'
    click_button 'Sign Up'
    expect(page).to have_content('Account created')
  end

  it 'displays the signup from content' do
    visit '/posts/new'
    expect(page).to have_content('Username')
    expect(page).to have_content('Email')
    expect(page).to have_content('Password')
  end

  it "updates a posts" do
    user = FactoryBot.create(:user)
    post = FactoryBot.create(:post, title: "Scrappy Doo", body: "Zombie Island", user: user)
    patch "/posts/#{post.id}", params: { post: { title: "Scooby Doo" } }
    expect(response).to have_http_status(:ok)
    expect(JSON.parse(response.body)["field"]).to eq("Scooby Doo")
  end
end
# Use describe and it blocks as shown in the lessons.
