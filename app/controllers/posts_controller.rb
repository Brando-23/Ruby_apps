class PostsController < ApplicationController
  load_and_authorize_resource
  before_action :set_topic,only: [:index, :new, :create]
  before_action :set_post, only: [:show, :edit, :update, :destroy]

  #show all records GET/topics/:topic_id/posts
  def index
    if @topic
    @posts = @topic.posts.paginate(page: params[:page], per_page: 10)
    else 
      @posts = Post.paginate(page: params[:page], per_page: 10).all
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

  if @post.save
    @post.update(tag_names: post_params[:tag_names]) if post_params[:tag_names].present?
    redirect_to topic_post_path(@topic, @post), notice: 'Post was successfully created.'
  else
    render :new, status: :unprocessable_entity
  end
  end


  #Trigger put request PATCH/PUT /topics/:topic_id/posts/:id
  def update
    @post = Post.find(params[:id])
    @topic = @post.topic
  if @post.update(post_params.except(:tag_names))
    @post.update(tag_names: post_params[:tag_names]) if post_params[:tag_names].present?
    redirect_to topic_post_path(@topic, @post), notice: "Post updated successfully"
  else
    render :edit, status: :unprocessable_entity
  end
  end


  #deleting record
def destroy
  @topic = @post.topic  # ✅ Add this line
  @post.destroy

  if @topic.present?
    redirect_to topic_posts_path(@topic), notice: "Post was successfully deleted."
  else
    redirect_to posts_path, notice: "Post was successfully deleted."
  end
end

def mark_as_read
  @post = Post.find(params[:id])
  read_status = current_user.post_users_read_statuses.find_or_initialize_by(post: @post)
  read_status.update(read: true)

  respond_to do |format|
    format.json { render json: { success: true, message: "Post marked as read" } }
  end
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
