# spec/student/users_request_spec.rb
# Write your request specs for Users here.
RSpec.describe 'Users', type: :request do
  let(:user) { FactoryBot.create(:user) }

  describe 'GET/index' do
    it 'list of users' do
      get users_path
      expect(response).to have_http_status(:ok)
    end
  end
  describe 'GET/new' do
    it ' new user form' do
      get new_user_path
      expect(response).to have_http_status(:ok)
    end
  end

  describe 'POST/create' do
    it 'creates a user' do
      post users_path, params: { user: { name: 'Scooby Doo', email: 'Scoobydoo@example.com' } }
      expect(response).to have_http_status(:created).or have_http_status(:ok)
      json = JSON.parse(response.body)
      expect(json['name']).to eq('Scooby Doo')
    end
  end

  describe 'GET/edit' do
    it 'edit a user' do
      get edit_user_path(user)
      expect(response).to have_http_status(:ok)
    end
  end

  describe 'GET/show' do
    it 'shows a user' do
      get user_path(user)
      expect(response).to have_http_status(:ok)
    end
  end
end
# Use describe and it blocks as shown in the lessons.
