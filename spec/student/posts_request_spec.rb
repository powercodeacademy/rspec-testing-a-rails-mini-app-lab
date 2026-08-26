require 'rails_helper'

RSpec.describe "PostsController", type: :request do
  let!(:post_record) { FactoryBot.create(:post) }

  describe 'GET index' do
    it 'returns a successful response' do
      get posts_path
      expect(response).to have_http_status(:ok)
    end
  end

  describe 'GET show' do
    it 'returns a successful response' do
      get post_path(post_record)
      expect(response).to have_http_status(:ok)
    end
  end

  describe 'GET new' do
    it 'returns a successful response' do
      get new_post_path
      expect(response).to have_http_status(:ok)
    end
  end

  describe 'GET edit' do
    it 'returns a successful response' do
      get edit_post_path(post_record)
      expect(response).to have_http_status(:ok)
    end
  end

  describe 'POST create' do
    it 'creates a new post and redirects' do
      user = FactoryBot.create(:user)
      post posts_path, params: { post: { title: 'New Post', body: 'New post body', user_id: user.id } }
      expect(response).to redirect_to(post_path(Post.last))
      expect(flash[:notice]).to eq('Post was successfully created.')
    end
  end

  describe 'PATCH update' do
    it 'updates the post and redirects' do
      patch post_path(post_record), params: { post: { title: 'Updated Title' } }
      expect(response).to redirect_to(post_path(post_record))
      expect(flash[:notice]).to eq('Post was successfully updated.')
    end
  end

  describe 'DELETE destroy' do
    it 'destroys the post and redirects' do
      delete post_path(post_record)
      expect(response).to redirect_to(posts_path)
      expect(flash[:notice]).to eq('Post was successfully destroyed.')
    end
  end
end
