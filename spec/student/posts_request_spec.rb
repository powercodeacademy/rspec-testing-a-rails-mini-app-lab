require "rails_helper"

RSpec.describe "Posts", type: :request do
  let!(:user) { FactoryBot.create(:user) }
  let!(:post_record) { FactoryBot.create(:post, user: user) }

  describe "GET /posts" do
    it "returns a successful response for index" do
      get posts_path

      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /posts/:id" do
    it "returns a successful response for show" do
      get post_path(post_record)

      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /posts/new" do
    it "returns a successful response for new" do
      get new_post_path

      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /posts/:id/edit" do
    it "returns a successful response for edit" do
      get edit_post_path(post_record)

      expect(response).to have_http_status(:success)
    end
  end

  describe "POST /posts" do
    it "creates a new post" do
      post posts_path, params: {
        post: {
          title: "New Post",
          body: "This is a new post.",
          user_id: user.id
        }
      }

      expect(response).to have_http_status(:redirect)
    end
  end

  describe "PATCH /posts/:id" do
    it "updates a post" do
      patch post_path(post_record), params: {
        post: {
          title: "Updated Post"
        }
      }

      expect(response).to have_http_status(:redirect)
    end
  end

  describe "DELETE /posts/:id" do
    it "destroys a post" do
      delete post_path(post_record)

      expect(response).to have_http_status(:redirect)
    end
  end
end