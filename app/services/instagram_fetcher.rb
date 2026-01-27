class InstagramFetcher
  def initialize(topic_id)
    @topic = Topic.find(topic_id)
  end

  def fetch
    raise NotImplementedError, "Subclasses must implement fetch"
  end

  protected

  def create_post(instagram_id, image_url, content, username: nil, avatar_url: nil)
    # Check if post already exists
    existing_post = @topic.posts.find_by(instagram_id: instagram_id)
    
    if existing_post
      # Update metadata if missing
      if existing_post.username.nil? && username.present?
        existing_post.update(username: username, avatar_url: avatar_url)
      end
      return existing_post
    end
    
    # Create new post
    post = @topic.posts.create!(
      instagram_id: instagram_id,
      image_url: image_url, 
      content: content,
      username: username,
      avatar_url: avatar_url
    )
    
    # The after_create_commit callback will handle the broadcast
    post
  end
end
