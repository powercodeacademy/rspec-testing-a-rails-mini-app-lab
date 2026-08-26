# spec/student/users_request_spec.rb
# Write your request specs for Users here.

# Use describe and it blocks as shown in the lessons.

RSpec.describe 'Users API', type: :request do
  describe 'GET requests' do
    let!(:user1) { User.create!(name: 'test1', email: 'test@fake.com') }
    let!(:user2) { User.create!(name: 'test2', email: 'fake@mail.co') }
    it 'returns specified user (show)' do
      get "/users/#{user2.id}"
      expect(response).to have_http_status(:ok)
      expect(response.body).to include(user2.name)
      expect(response.body).not_to include(user1.name)
    end

    it 'returns all users (index)' do
      get '/users/'
      expect(response).to have_http_status(:ok)
      expect(response.body).to include(user2.name)
      expect(response.body).to include(user1.name)
    end
  end

  describe 'POST and PATCH requests' do
    let!(:user1) { User.create!(name: 'test1', email: 'test@fake.com') }
    it 'creates a user (create and new)' do
      post '/users', params: { user: { name: 'leem', email: 'test@leemail.com' } }
      expect(response).to have_http_status(:found)

      follow_redirect!
      expect(response.body).to include('leem')
    end

    it 'prevents user with bad data from being created' do
      post '/users', params: { user: { name: 'leem' } }
      expect(response).to have_http_status(:unprocessable_entity)
    end

    it 'updates user (edit)' do
      patch "/users/#{user1.id}", params: { user: { email: 'testing@test.com' } }
      expect(response).to have_http_status(:found)

      follow_redirect!
      expect(response.body).to include('testing@test.com')
    end
  end

  describe 'DELETE request' do
    let!(:user1) { User.create!(name: 'test1', email: 'test@fake.com') }
    let!(:user2) { User.create!(name: 'test2', email: 'fake@mail.co') }
    it 'deletes a user (destroy)' do
      expect {
        delete "/users/#{user1.id}"
    }.to change { User.count }.by(-1)
    end
  end
end
