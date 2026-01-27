class Post < ApplicationRecord
  belongs_to :topic, touch: true

  validates :content, presence: true
  
  # When a post is created, broadcast it to the topic stream
  after_create_commit do
    # 1. Add the new post to the grid
    broadcast_prepend_to "topic_#{topic_id}_posts", target: "posts_grid"
    
    # 2. Remove the empty state if it exists
    broadcast_remove_to "topic_#{topic_id}_posts", target: "empty_state"
  end
end
