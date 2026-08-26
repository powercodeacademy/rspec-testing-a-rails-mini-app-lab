require 'rails_helper'

RSpec.describe "UsersController", type: :request do
  let!(:user) { FactoryBot.create(:user) }

  describe 'GET index' do
    it 'returns a successful response' do
      get users_path
      expect(response).to have_http_status(:ok)
    end
  end

  describe 'GET show' do
    it 'returns a successful response' do
      get user_path(user)
      expect(response).to have_http_status(:ok)
    end
  end

  describe 'GET new' do
    it 'returns a successful response' do
      get new_user_path
      expect(response).to have_http_status(:ok)
    end
  end

  describe 'GET edit' do
    it 'returns a successful response' do
      get edit_user_path(user)
      expect(response).to have_http_status(:ok)
    end
  end

  describe 'POST create' do
    it 'creates a new user and redirects' do
      post users_path, params: { user: { name: 'New User', email: 'new-user@example.com' } }
      expect(response).to redirect_to(user_path(User.last))
      expect(flash[:notice]).to eq('User was successfully created.')
    end
  end

  describe 'PATCH update' do
    it 'updates the user and redirects' do
      patch user_path(user), params: { user: { name: 'Updated Name' } }
      expect(response).to redirect_to(user_path(user))
      expect(flash[:notice]).to eq('User was successfully updated.')
    end
  end

  describe 'DELETE destroy' do
    it 'destroys the user and redirects' do
      delete user_path(user)
      expect(response).to redirect_to(users_path)
      expect(flash[:notice]).to eq('User was successfully destroyed.')
    end
  end
end
