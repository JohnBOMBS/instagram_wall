class TopicsController < ApplicationController
  def index
    # Landing page
    @topic = Topic.new
  end

  def create
    @topic = Topic.find_or_create_by(name: topic_params[:name])
    
    if @topic.persisted?
      # Kick off the background job immediately
      TopicUpdateJob.perform_later(@topic.id)
      redirect_to topic_path(@topic)
    else
      render :index, status: :unprocessable_entity
    end
  end

  def show
    @topic = Topic.find(params[:id])
    @posts = @topic.posts.order(created_at: :desc)
    # Ensure job is running if they visit directly
    # Debounce: Only start a new job if the topic hasn't been updated in the last 15 seconds
    # This prevents duplicate background workers when users refresh the page.
    if @posts.empty? || @topic.updated_at < 15.seconds.ago
      TopicUpdateJob.perform_later(@topic.id)
    end
  end

  private

  def topic_params
    params.require(:topic).permit(:name)
  end
end
