class RatingsController < ApplicationController
  before_action :set_post

  def create
    @rating = @post.ratings.new(rating_params)
    if @rating.save
      redirect_to topic_post_path(@post.topic, @post), notice: 'Rating submitted successfully.'
    else
      redirect_to topic_post_path(@post.topic, @post), alert: 'Failed to submit rating. Please ensure the star rating is between 1 and 5.'
    end
  end

  private

  def set_post
    @post=Post.find(params[:post_id])
  end

  def rating_params
    params.require(:rating).permit(:star)
  end
end
