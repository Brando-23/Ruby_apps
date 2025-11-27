class Rating < ApplicationRecord
  belongs_to :post

  validates :star, presence: true, inclusion: {in: 1..5}

  after_save :update_post_rating

  def update_post_rating
    post.update(rating_average: post.ratings.average(:star))
  end
end
