class MockFetcher < InstagramFetcher
  def fetch
    # Simulate finding 1-3 new posts
    rand(1..3).times do
      create_post(
        SecureRandom.uuid,
        random_image_url,
        random_content
      )
    end
  end

  private

  def random_image_url
    # Use local generated images for reliability
    topics = {
      "nature" => "nature1.png",
      "tech" => "tech1.png", 
      "cats" => "cat1.png",
      "food" => "food1.png"
    }
    
    # Try to match topic, otherwise random from available
    image_file = topics[@topic.name.downcase] || topics.values.sample
    
    "/demo_images/#{image_file}"
  end

  def random_content
    [
      "Loving this ##{@topic.name} vibe! 😍",
      "Just found this amazing ##{@topic.name} spot.",
      "Can't get enough of ##{@topic.name} ✨",
      "Best day ever! ##{@topic.name}",
      "Who else loves ##{@topic.name}? 🙌"
    ].sample
  end
end
