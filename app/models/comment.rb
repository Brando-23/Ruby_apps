class Comment < ApplicationRecord
  belongs_to :post
  validates :body, presence: true
  validates :author, presence: true

  belongs_to :user

  has_many :user_comment_ratings
  has_many :rated_by_users, through: :user_comment_ratings
end
