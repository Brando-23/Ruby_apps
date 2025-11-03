class Rating < ApplicationRecord
  belongs_to :post

  validates :star, presence: true, inclusion: {in: 1..5}
end
