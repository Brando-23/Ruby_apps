class PostsController < ApplicationController

  before_action :set_topic
  before_action :set_post, only: [:show, :edit, :update, :destroy]

  #show all records GET/topics/:topic_id/posts
  def index
    @posts = @topic.posts.order(created_at: :desc)
  end

  #Render single record GET/topics/:topic_id/posts/:id
  def show
  end

  #Render form for new record GET /topics/:topic_id/posts/new
  def new
    @post = @topic.posts.build
  end

  #Render form for editing record  GET /topics/:topic_id/posts/:id/edit
  def edit
  end

  #process form submission POST /topics/:topic_id/posts
  def create
    @post = @topic.posts.build(post_params)

    if @post.save
      redirect_to topic_post_path(@topic, @post), notice: 'Post was successfully created.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  #Trigger put request PATCH/PUT /topics/:topic_id/posts/:id
  def update
    if @post.update(post_params)
      redirect_to topic_post_path(@topic,@post), notice: "post updated successfully"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  #deleting record
  def destroy
    @post.destroy
    redirect_to topic_posts_path(@topic), notice: "Post was successfully deleted."
  end

  private
  
  def set_topic
    @topic = Topic.find(params[:topic_id])
  rescue ActiveRecord::RecordNotFound
    redirect_to topics_path, alert: "Topic not found"
  end

  def set_post
    @post =Post.find(params[:id])
  end

  def post_params
    params.require(:post).permit(:title, :body)
  end
end
