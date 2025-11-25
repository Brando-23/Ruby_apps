class Post < ApplicationRecord
  belongs_to :topic, optional: true
  has_many :comments, dependent: :destroy
  has_many :post_tags, dependent: :destroy
  has_many :tags, through: :post_tags
  has_many :ratings, dependent: :destroy
  has_one_attached :image

  validates :title, presence: true,length:{maximum:20,message:"Title should not excees 20 characters"}
  validates :body, presence: true

  belongs_to :user
  
  has_and_belongs_to_many :read_by_users,class_name:"User", join_table: "post_read_statuses"

  scope :between_dates, ->(start_date,end_date) { where(created_at:start_date..end_date)}
  # Ex:- scope :active, -> {where(:active => true)}

  def tag_names=(names)
    self.tags = names.split(",").map(&:strip).reject(&:blank?).map do |name|
      Tag.find_or_create_by(name: name)
    end
  end

  def tag_names
    tags.map(&:name).join(", ")
  end
end
