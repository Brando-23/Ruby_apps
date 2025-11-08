# app/controllers/comments_controller.rb
class CommentsController < ApplicationController
  before_action :set_post
  load_and_authorize_resource except: :create


  def create
    @comment = @post.comments.new(comment_params)
    @comment.user=current_user
    if @comment.save
      redirect_to post_path(@post), notice: "Comment added."
    else
      @comments = @post.comments.order(created_at: :asc)
      @new_comment = @comment
      flash.now[:alert] = "Unable to save comment."
      render "posts/show"
    end
  end

  def destroy
    @comment = @post.comments.find(params[:id])
    @comment.destroy
    redirect_to post_path(@post), notice: "Comment deleted."
  end

  private

  def set_post
    @post = Post.find(params[:post_id])
  end

  def comment_params
    params.require(:comment).permit(:author, :body)
  end
end
