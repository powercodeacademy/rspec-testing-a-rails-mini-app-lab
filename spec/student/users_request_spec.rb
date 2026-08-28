# frozen_string_literal: true

RSpec.describe "Users", type: :request do
  let(:user) { FactoryBot.create(:user) }

  describe "GET /users (index)" do
    it "returns a successful response" do
      get users_path
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /users/:id (show)" do
    it "returns a successful response" do
      get user_path(user)
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /users/new (new)" do
    it "returns a successful response" do
      get new_user_path
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /users/:id/edit (edit)" do
    it "returns a successful response" do
      get edit_user_path(user)
      expect(response).to have_http_status(:success)
    end
  end

  describe "POST /users (create)" do
    it "creates a new user and redirects" do
      expect {
        post users_path, params: { user: { name: "New User", email: "new@example.com" } }
      }.to change(User, :count).by(1)
      expect(response).to redirect_to(User.last)
      expect(flash[:notice]).to eq("User was successfully created.")
    end
  end

  describe "PATCH /users/:id (update)" do
    it "updates the user and redirects" do
      patch user_path(user), params: { user: { name: "Updated Name" } }
      user.reload
      expect(user.name).to eq("Updated Name")
      expect(response).to redirect_to(user)
    end
  end

  describe "DELETE /users/:id (destroy)" do
    it "destroys the user and redirects" do
      user_to_delete = FactoryBot.create(:user)
      expect {
        delete user_path(user_to_delete)
      }.to change(User, :count).by(-1)
      expect(response).to redirect_to(users_path)
    end
  end
end
