class Comment < ApplicationRecord
  belongs_to :user, optional: true
  belongs_to :post, optional: true

  validate :must_have_post
  validate :must_have_user

  private

  def must_have_post
    if post.nil?
      errors.add(:base, "Comment must belong to a post")
    end
  end

  def must_have_user
    if user.nil?
      errors.add(:base, "Comment must belong to a user")
    end
  end
end