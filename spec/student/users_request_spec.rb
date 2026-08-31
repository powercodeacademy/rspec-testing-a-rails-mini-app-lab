require "rails_helper"

RSpec.describe "Users", type: :request do
  let!(:user) { FactoryBot.create(:user) }

  describe "GET /users" do
    it "returns a successful response for index" do
      get users_path

      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /users/:id" do
    it "returns a successful response for show" do
      get user_path(user)

      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /users/new" do
    it "returns a successful response for new" do
      get new_user_path

      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /users/:id/edit" do
    it "returns a successful response for edit" do
      get edit_user_path(user)

      expect(response).to have_http_status(:success)
    end
  end

  describe "POST /users" do
    it "creates a new user" do
      post users_path, params: {
        user: {
          name: "New User",
          email: "newuser@example.com"
        }
      }

      expect(response).to have_http_status(:redirect)
    end
  end

  describe "PATCH /users/:id" do
    it "updates a user" do
      patch user_path(user), params: {
        user: {
          name: "Updated User"
        }
      }

      expect(response).to have_http_status(:redirect)
    end
  end

  describe "DELETE /users/:id" do
    it "destroys a user" do
      delete user_path(user)

      expect(response).to have_http_status(:redirect)
    end
  end
end