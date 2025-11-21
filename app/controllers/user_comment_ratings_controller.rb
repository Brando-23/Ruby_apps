class UserCommentRatingsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_comment

  def new
    @rating= UserCommentRating.new
  end

  def create
    @rating = @comment.user_comment_ratings.new(user_comment_rating_params)
    @rating.user=current_user

    if @rating.save
      redirect_to comment_user_comment_ratings_path(@comment), notice: "Rating was successfully created."
    else
      render :new 
    end
  end

  def index
    @ratings = @comment.user_comment_ratings.includes(:user)
  end

  private 
  def set_comment
    @comment = Comment.find(params[:comment_id])
  end

  def user_comment_rating_params
    params.require(:user_comment_rating).permit(:rating)
  end
end
