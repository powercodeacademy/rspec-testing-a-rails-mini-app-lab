# spec/student/posts_request_spec.rb
# Write your request specs for Posts here.

# Use describe and it blocks as shown in the lessons.
RSpec.describe 'Posts API', type: :request do
  describe 'GET requests' do
    let!(:post1) { create(:post) }
    let!(:post2) { create(:post, title: 'test2') }
    let!(:post3) { create(:post, title: 'test3') }

    it 'returns specified post (show)' do
      get "/posts/#{post2.id}"
      expect(response).to have_http_status(:ok)
      expect(response.body).to include(post2.title)
      expect(response.body).not_to include(post1.title)
    end

    it 'returns all posts (index)' do
      get '/posts/'
      expect(response).to have_http_status(:ok)
      expect(response.body).to include(post2.title)
      expect(response.body).to include(post3.title)
    end
  end

  describe 'POST and PATCH requests' do
    let!(:post1) { create(:post) }

    it 'creates a post (create and new)' do
      post '/posts', params: { post: { title: 'testing_creation', body: 'this is a test', user_id: create(:user).id } }
      expect(response).to have_http_status(:found)

      follow_redirect!
      expect(response.body).to include('testing_creation')
    end

    it 'updates post (edit)' do
      patch "/posts/#{post1.id}", params: { post: { body: 'this was updated' } }
      expect(response).to have_http_status(:found)

      follow_redirect!
      expect(response.body).to include('this was updated')
    end
  end

  describe 'DELETE requests' do
    let!(:post1) { create(:post) }
    let!(:post2) { create(:post, title: 'test2') }
    it 'deletes a post (destroy)' do
      expect {
        delete "/posts/#{post2.id}"
    }.to change { Post.count }.by(-1)
    end
  end
end
