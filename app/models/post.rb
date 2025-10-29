class Post < ApplicationRecord
  has_rich_text :body
  has_many :comments
  belongs_to :user, foreign_key: "author_id"

  after_create_commit { broadcast_prepend_to "posts", partial: "posts/post_with_link" }

  paginates_per 5
end
