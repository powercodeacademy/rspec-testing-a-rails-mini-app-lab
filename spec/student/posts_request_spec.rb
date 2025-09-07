RSpec.describe 'Posts', type: :request do
  let(:user) { FactoryBot.create(:user) }
  let(:post_record) { FactoryBot.create(:post, title: 'Scooby', body: 'Doo') }

  describe 'GET/index' do
    it 'successful response' do
      get posts_path
      expect(response).to have_http_status(:ok)
    end
  end

  describe 'POST/create' do
    it 'creates a post' do
      post posts_path, params: { post: { title: 'Scrabby', body: 'Doo', user_id: user.id } }
      expect(response).to have_http_status(:redirect)
    end
  end

  describe 'GET/posts/:id/edit' do
    it 'edits a post' do
      get edit_post_path(post_record)
      expect(response).to have_http_status(:ok)
    end
  end

  describe 'GET/posts/:id' do
    it 'show a post' do
      get post_path(post_record)
      expect(response).to have_http_status(:ok)
    end
  end
end
