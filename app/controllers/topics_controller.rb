class TopicsController < ApplicationController
    before_action :set_topic, only: [:show, :edit, :update, :destroy]
  def index
      @topics = Topic.all
    #  @topics = Topic.includes(:posts)
  end

  def show
    @topic = Topic.find(params[:id])
  end

  def new
    @topic = Topic.new
  end

  def create
    @topic = Topic.new(topic_params)
    if @topic.save
      redirect_to topics_path, notice: "Topic was successfully created."
    else
      render :new
    end
  end

  def edit
  end

  def update
    if @topic.update(topic_params)
      redirect_to topics_path, notice: "Topic was successfully updated."
    else
      render :edit
    end
  end

  def destroy 
    @topic = Topic.find(params[:id])
    @topic.destroy
    redirect_to topics_path, notice: "Topic was successfully deleted."
  end

  private
  def topic_params
    params.require(:topic).permit(:name)
  end

  def set_topic
    @topic = Topic.find(params[:id])
  end
end
