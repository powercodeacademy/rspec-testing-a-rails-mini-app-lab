require 'rails_helper'

RSpec.describe 'Users', type: :request do
  let!(:user) { FactoryBot.create(:user) }

  describe 'index' do
    it 'returns a successful response' do
      get users_path

      expect(response).to have_http_status(:ok)
    end
  end

  describe 'show' do
    it 'returns a successful response' do
      get user_path(user)

      expect(response).to have_http_status(:ok)
    end
  end

  describe 'new' do
    it 'returns a successful response' do
      get new_user_path

      expect(response).to have_http_status(:ok)
    end
  end

  describe 'edit' do
    it 'returns a successful response' do
      get edit_user_path(user)

      expect(response).to have_http_status(:ok)
    end
  end

  describe 'create' do
    it 'creates a new user' do
      expect do
        post users_path, params: {
          user: {
            name: 'New User',
            email: 'newuser@example.com'
          }
        }
      end.to change(User, :count).by(1)

      expect(response).to have_http_status(:redirect)
    end
  end

  describe 'update' do
    it 'updates the user' do
      patch user_path(user), params: {
        user: {
          name: 'Updated User',
          email: user.email
        }
      }

      expect(response).to have_http_status(:redirect)
      expect(user.reload.name).to eq('Updated User')
    end
  end

  describe 'destroy' do
    it 'destroys the user' do
      expect do
        delete user_path(user)
      end.to change(User, :count).by(-1)

      expect(response).to redirect_to(users_url)
    end
  end
end
