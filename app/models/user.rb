class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  has_many :posts
  has_many :comments

  has_and_belongs_to_many :read_posts,class_name:"Post", join_table: "post_read_statuses"

  has_many :user_comment_ratings
  has_many :rated_comments, through: :user_comment_ratings, source: :comment

  after_create :send_welcome_msg

  private

  def send_welcome_msg
    WelcomeEmailJob.set(wait: 10.seconds).perform_later(self.id)
  end



end
