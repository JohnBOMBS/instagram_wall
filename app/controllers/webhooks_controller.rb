class WebhooksController < ApplicationController
  skip_before_action :verify_authenticity_token

  def instagram
    # Simulate processing payload from Instagram
    # In a real app, you would verify the signature here.
    
    payload = params
    
    # Extract data (simplified for simulation)
    # Expecting: { topic_name: "cats", image_url: "...", caption: "...", ... }
    
    topic_name = payload[:topic_name] || "general"
    topic = Topic.find_or_create_by(name: topic_name)
    
    if topic
      Post.create!(
        topic: topic,
        content: payload[:caption],
        image_url: payload[:image_url],
        instagram_id: payload[:instagram_id] || "webhook_#{Time.now.to_f}",
        username: payload[:username],
        avatar_url: payload[:avatar_url]
      )
      render json: { status: "success", message: "Post created via Webhook" }, status: :ok
    else
      render json: { status: "error", message: "Topic not found" }, status: :unprocessable_entity
    end
  rescue => e
    Rails.logger.error "Webhook Error: #{e.message}"
    render json: { status: "error", message: e.message }, status: :internal_server_error
  end
end
