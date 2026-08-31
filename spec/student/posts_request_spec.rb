require 'rails_helper'

RSpec.describe 'Posts', type: :request do
  let!(:user) { FactoryBot.create(:user) }
  let!(:post_record) { FactoryBot.create(:post, user: user) }

  describe 'index' do
    it 'returns a successful response' do
      get posts_path

      expect(response).to have_http_status(:ok)
    end
  end

  describe 'show' do
    it 'returns a successful response' do
      get post_path(post_record)

      expect(response).to have_http_status(:ok)
    end
  end

  describe 'new' do
    it 'returns a successful response' do
      get new_post_path

      expect(response).to have_http_status(:ok)
    end
  end

  describe 'edit' do
    it 'returns a successful response' do
      get edit_post_path(post_record)

      expect(response).to have_http_status(:ok)
    end
  end

  describe 'create' do
    it 'creates a new post' do
      expect do
        post posts_path, params: {
          post: {
            title: 'New Post',
            body: 'This is a new post.',
            user_id: user.id
          }
        }
      end.to change(Post, :count).by(1)

      expect(response).to have_http_status(:redirect)
    end
  end

  describe 'update' do
    it 'updates the post' do
      patch post_path(post_record), params: {
        post: {
          title: 'Updated Post',
          body: post_record.body,
          user_id: user.id
        }
      }

      expect(response).to have_http_status(:redirect)
      expect(post_record.reload.title).to eq('Updated Post')
    end
  end

  describe 'destroy' do
    it 'destroys the post' do
      post_record

      expect do
        delete post_path(post_record)
      end.to change(Post, :count).by(-1)

      expect(response).to redirect_to(posts_url)
    end
  end
end
