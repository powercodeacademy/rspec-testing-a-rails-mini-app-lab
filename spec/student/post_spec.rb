# spec/student/post_spec.rb
# Write your model specs for the Post model here.
RSpec.describe Post, type: :model do
  it { should belong_to(:user) }
  it { should validate_presence_of(:title) }
  it { should validate_presence_of(:body) }
end
# Use describe and it blocks as shown in the lessons.
