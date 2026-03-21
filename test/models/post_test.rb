require "test_helper"

class PostTest < ActiveSupport::TestCase
  test "draft post can be updated" do
    user = User.create!(email: "draft@example.com", password: "12345678", password_confirmation: "12345678")
    post = Post.create!(title: "Draft", body: "content", published: false, user: user)
    post.update!(title: "Updated Draft")
    assert_equal "Updated Draft", post.title
  end

  test "published post cannot be updated" do
    user = User.create!(email: "truth@example.com", password: "12345678", password_confirmation: "12345678")
    post = Post.create!(title: "Truth", body: "content", published: true, user: user)
    post.title = "Edited Truth"
    assert_not post.valid?
    assert_includes post.errors[:base], "Published posts cannot be edited"
  end

  test "draft post can be published" do
    user = User.create!(email: "canpublish@example.com", password: "12345678", password_confirmation: "12345678")
    post = Post.create!(title: "Draft", body: "content", published: false, user: user)

    assert post.update(published: true)
    assert post.published?
  end
end
