class Post < ApplicationRecord
  belongs_to :topic, optional: true
  has_many :comments, dependent: :destroy
  has_many :post_tags, dependent: :destroy
  has_many :tags, through: :post_tags
  has_many :ratings, dependent: :destroy
  has_one_attached :image

  validates :title, presence: true
  validates :body, presence: true

  belongs_to :user
  
has_many :post_users_read_statuses
has_many :read_by_users, through: :post_users_read_statuses, source: :user

  def tag_names=(names)
    self.tags = names.split(",").map(&:strip).reject(&:blank?).map do |name|
      Tag.find_or_create_by(name: name)
    end
  end

  def tag_names
    tags.map(&:name).join(", ")
  end
end
