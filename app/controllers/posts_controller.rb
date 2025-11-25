class PostsController < ApplicationController
  load_and_authorize_resource
  before_action :set_topic,only: [:index, :new, :create]
  before_action :set_post, only: [:show, :edit, :update, :destroy]

  #show all records GET/topics/:topic_id/posts
  def index
    if params[:start_date].present? && params[:to_date].present?
      start_date = Date.parse(params[:start_date])
      end_date = Date.parse(params[:to_date])
      @posts = Post.between_dates(start_date,end_date).includes(:topic,:tags,:comments,:ratings).paginate(page: params[:page], per_page: 10)
      @topic = nil # To avoid confusion in the url path 
      return
    end
    
    if @topic
    @posts = @topic.posts.includes(:tags,:comments,:ratings).paginate(page: params[:page], per_page: 10)
    else 
      @posts = Post.includes(:tags,:comments,:ratings).paginate(page: params[:page], per_page: 10).all
    end
  end

  #Render single record GET/topics/:topic_id/posts/:id
  def show
    @post = Post.find(params[:id])
    @topic = @post.topic  
    @comments = @post.comments.order(created_at: :asc)
    @new_comment = @post.comments.new
    @ratings_summary = @post.ratings.group(:star).count
  end

  #Render form for new record GET /topics/:topic_id/posts/new
  def new
    @post = @topic.posts.build
  end

  #Render form for editing record  GET /topics/:topic_id/posts/:id/edit
  def edit
     @post = Post.find(params[:id])
      @topic = @post.topic
  end

  #process form submission POST /topics/:topic_id/posts
def create
  @post = @topic ? @topic.posts.build(post_params.except(:tag_names)) : Post.new(post_params.except(:tag_names))
  @post.user=current_user
    respond_to do |format|
      if @post.save
        @post.update(tag_names: post_params[:tag_names]) if post_params[:tag_names].present?
        format.js # Renders create.js.erb automatically
      else
        format.js # Renders create.js.erb automatically
      end
    end
end


  #Trigger put request PATCH/PUT /topics/:topic_id/posts/:id
  def update
    @post = Post.find(params[:id])
    @topic = @post.topic
    respond_to do |format|
      if @post.update(post_params.except(:tag_names))
        @post.update(tag_names: post_params[:tag_names]) if post_params[:tag_names].present?
        format.js #render update.js.erb
      else
        format.js #render update.js.erb
      end
    end
  end


  #deleting record
def destroy
  @topic = @post.topic  
  @post.destroy

  if @topic.present?
    redirect_to topic_posts_path(@topic), notice: "Post was successfully deleted."
  else
    redirect_to posts_path, notice: "Post was successfully deleted."
  end
end

def mark_as_read
  @post= Post.find(params[:id])
  current_user.read_posts << @post unless current_user.read_posts.include?(@post)
  render json: {status:"marked as read"}
end

  private
  
  def set_topic
    @topic = Topic.find_by(id: params[:topic_id])
  end

  def set_post
    @post =Post.find(params[:id])
  end

  def post_params
    params.require(:post).permit(:title, :body, :tag_names, :image)
  end
end
