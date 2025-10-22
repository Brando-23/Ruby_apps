class Post < ApplicationRecord
  belongs_to :topic, optional: true

    validates :title, presence: true
  validates :body, presence: true
end
