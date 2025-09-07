# spec/student/users_request_spec.rb
# Write your request specs for Users here.
RSpec.describe User, type: :request do
  it 'list of users' do
    get users_path
    expect(response).to have_http_status(:ok)
  end

  it 'create a user' do
    post users_path, params: { user: { name: 'Scooby Doo', email: "user#{rand(1000)}@example.com" } }
    expect(response).to have_http_status(:created)
    json = JSON.parse(response.body)
    expect(json['name']).to eq('Scooby Doo')
  end
end
# Use describe and it blocks as shown in the lessons.
