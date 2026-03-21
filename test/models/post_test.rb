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

  test "comment cannot be created without post" do
    user = User.create!(email: "test@test.com", password: "password")
    comment = Comment.new(body: "comment", user: user, post: nil)

    assert_not comment.valid? 
    assert_includes comment.errors[:base], "Comment must belong to a post"
  end

  test "comment cannot be created without user" do
    user = User.create!(email: "test2@test.com", password: "password")

    post = Post.create!(title: "Draft", body: "content", published: false, user: user)
    comment = Comment.new(body: "comment", post: post, user: nil)
    
    assert_not comment.valid?
    assert_includes comment.errors[:base], "Comment must belong to a user"
  end

  test "post requires title" do
    post = Post.new(title: "", body: "content")
    assert_not post.valid?
    assert_includes post.errors[:title], "can't be blank"
  end

  test "post requires body" do
    post = Post.new(title: "Title", body: "")
    assert_not post.valid?
    assert_includes post.errors[:body], "can't be blank"
  end

  test "post can have tags" do
    user = User.create!(email: "tag@test.com", password: "password")

    post = Post.create!(
      title: "Tagged Post",
      body: "content",  
      published: false,
      user: user
    )

    tag = Tag.create!(name: "Rails")

    post.tags << tag

    assert_includes post.tags, tag
    assert_includes tag.posts, post
  end
end
