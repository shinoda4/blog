class Post < ApplicationRecord
  has_rich_text :body
  has_many :comments
  belongs_to :user, foreign_key: "author_id"
end
