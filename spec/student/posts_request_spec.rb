# frozen_string_literal: true

RSpec.describe "Posts", type: :request do
  let(:user) { FactoryBot.create(:user) }
  let(:post_record) { FactoryBot.create(:post, user: user) }

  describe "GET /posts (index)" do
    it "returns a successful response" do
      get posts_path
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /posts/:id (show)" do
    it "returns a successful response" do
      get post_path(post_record)
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /posts/new (new)" do
    it "returns a successful response" do
      get new_post_path
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /posts/:id/edit (edit)" do
    it "returns a successful response" do
      get edit_post_path(post_record)
      expect(response).to have_http_status(:success)
    end
  end

  describe "POST /posts (create)" do
    it "creates a new post and redirects" do
      expect {
        post posts_path, params: { post: { title: "New Post", body: "Some body", user_id: user.id } }
      }.to change(Post, :count).by(1)
      expect(response).to redirect_to(Post.last)
      expect(flash[:notice]).to eq("Post was successfully created.")
    end
  end

  describe "PATCH /posts/:id (update)" do
    it "updates the post and redirects" do
      patch post_path(post_record), params: { post: { title: "Updated Title" } }
      post_record.reload
      expect(post_record.title).to eq("Updated Title")
      expect(response).to redirect_to(post_record)
    end
  end

  describe "DELETE /posts/:id (destroy)" do
    it "destroys the post and redirects" do
      post_to_delete = FactoryBot.create(:post, user: user)
      expect {
        delete post_path(post_to_delete)
      }.to change(Post, :count).by(-1)
      expect(response).to redirect_to(posts_path)
    end
  end
end