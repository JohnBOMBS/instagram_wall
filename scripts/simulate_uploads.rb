
# scripts/simulate_uploads.rb
# Usage: bundle exec rails runner scripts/simulate_uploads.rb

puts "🚀 Starting Simulation Mode..."
puts "📸 Uploading new photo every 15 seconds..."

# List of demo images to cycle through
IMAGES = [
  "https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?w=800&q=80", # Cat
  "https://images.unsplash.com/photo-1573865526739-10659fec78a5?w=800&q=80", # Cat
  "https://images.unsplash.com/photo-1495360019602-e001922271aa?w=800&q=80", # Cat
  "https://images.unsplash.com/photo-1533738363-b7f9aef128ce?w=800&q=80",    # Cat
  "https://images.unsplash.com/photo-1592194996308-7b43878e84a6?w=800&q=80", # Cat
  "https://images.unsplash.com/photo-1517331160981-41295e42a930?w=800&q=80", # Party
  "https://images.unsplash.com/photo-1492684223066-81342ee5ff30?w=800&q=80", # Event
  "https://images.unsplash.com/photo-1516450360452-9312f5e86fc7?w=800&q=80", # Party
  "https://images.unsplash.com/photo-1485217988980-11786ced9454?w=800&q=80", # Cyberpunk
  "https://images.unsplash.com/photo-1496096265110-f83ad7f96608?w=800&q=80"  # Tech
]

USERS = [
  { username: "john_doe", avatar: "https://randomuser.me/api/portraits/men/1.jpg" },
  { username: "jane_smith", avatar: "https://randomuser.me/api/portraits/women/2.jpg" },
  { username: "cool_cat_lover", avatar: "https://randomuser.me/api/portraits/men/3.jpg" },
  { username: "travel_guru", avatar: "https://randomuser.me/api/portraits/women/4.jpg" },
  { username: "tech_wizard", avatar: "https://randomuser.me/api/portraits/men/5.jpg" }
]

CAPTIONS = [
  "Amazing vibes! #vibes",
  "Check this out! So cool.",
  "Living my best life ✨",
  "Can't believe this happened!",
  "Just another day in paradise 🌴",
  "Who else loves this? ❤️",
  "Weekend mood 🚀",
  "Photography is life 📸",
  "Coding all night long 💻",
  "Insta worthy moment!"
]

loop do
  # 1. Select a Topic (Use the most recently updated one, or create default)
  topic = Topic.order(updated_at: :desc).first
  
  unless topic
    puts "⚠️ No topic found. Waiting..."
    sleep 5
    next
  end

  # 2. Select Random Data
  image = IMAGES.sample
  user = USERS.sample
  caption = "#{CAPTIONS.sample} ##{topic.name}"
  
  # 3. Create Post
  puts "Creating post for ##{topic.name} by @#{user[:username]}..."
  
  begin
    # Using create! to trigger callbacks (Turbo Streams)
    Post.create!(
      topic: topic,
      content: caption,
      image_url: image,
      instagram_id: "sim_#{Time.now.to_f}", # Unique ID
      username: user[:username],
      avatar_url: user[:avatar]
    )
    puts "✅ Post created! (Next one in 15s)"
  rescue => e
    puts "❌ Error creating post: #{e.message}"
  end
  
  # 4. Wait 15 seconds
  sleep 15
end
