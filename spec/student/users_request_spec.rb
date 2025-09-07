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
      post users_path, params: { user: { name: 'Scooby Doo', email: 'shaggy@example.com' } }
      expect(response).to have_http_status(:found)
      follow_redirect!

      expect(response.body).to include('Scooby Doo')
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

  describe 'PATCH /users/:id' do
    it 'update a user' do
      patch user_path(user), params: { user: { name: 'Daphine' } }
      expect(response).to have_http_status(:ok)
    end
  end

  describe 'DELETE/user/:id' do
    it 'destroy a user' do
      delete user_path(user)
      expect(response).to have_http_status(:redirect)
    end
  end
end
