require 'net/http'
require 'uri'
require 'json'

namespace :simulation do
  desc "Simulate user uploads every 15 seconds"
  task start: :environment do
    puts "🚀 Starting Simulation Mode (Rake Task)..."
    puts "📸 Uploading new photo every 15 seconds..."
    puts "Press Ctrl+C to stop."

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

    # Categorized images for topic matching
    # Using local variables instead of constants to avoid dynamic assignment errors
    topic_images = {
      "cat" => [
        "https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?w=800&q=80",
        "https://images.unsplash.com/photo-1573865526739-10659fec78a5?w=800&q=80",
        "https://images.unsplash.com/photo-1495360019602-e001922271aa?w=800&q=80",
        "https://images.unsplash.com/photo-1533738363-b7f9aef128ce?w=800&q=80",
        "https://images.unsplash.com/photo-1592194996308-7b43878e84a6?w=800&q=80"
      ],
      "dog" => [
        "https://images.unsplash.com/photo-1543466835-00a7907e9de1?w=800&q=80",
        "https://images.unsplash.com/photo-1537151608828-ea2b11777ee8?w=800&q=80",
        "https://images.unsplash.com/photo-1583511655857-d19b40a7a54e?w=800&q=80"
      ],
      "food" => [
        "https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=800&q=80",
        "https://images.unsplash.com/photo-1467003909585-2f8a7270028d?w=800&q=80",
        "https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=800&q=80"
      ],
      "travel" => [
        "https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?w=800&q=80",
        "https://images.unsplash.com/photo-1476514525535-07fb3b4ae5f1?w=800&q=80",
        "https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=800&q=80"
      ],
      "tech" => [
        "https://images.unsplash.com/photo-1485217988980-11786ced9454?w=800&q=80",
        "https://images.unsplash.com/photo-1496096265110-f83ad7f96608?w=800&q=80",
        "https://images.unsplash.com/photo-1518770660439-4636190af475?w=800&q=80"
      ]
    }

    # Fallback images
    default_images = [
      "https://images.unsplash.com/photo-1517331160981-41295e42a930?w=800&q=80", # Party
      "https://images.unsplash.com/photo-1492684223066-81342ee5ff30?w=800&q=80", # Event
      "https://images.unsplash.com/photo-1516450360452-9312f5e86fc7?w=800&q=80"  # Party
    ]

    loop do
      # 1. Identify "Active" Topics
      # Users visiting a topic page update its 'updated_at' timestamp via the controller/job
      # So we fetch all topics updated in the last 10 minutes.
      active_topics = Topic.where("updated_at > ?", 10.minutes.ago)
      
      # Fallback: If no one is online, keep the most recent one alive so the demo never looks empty
      if active_topics.empty?
        recent = Topic.order(updated_at: :desc).first
        active_topics = [recent] if recent
      end

      if active_topics.empty?
        puts "⚠️ No topics found at all. Waiting..."
        sleep 5
        next
      end

      puts "⚡ Generating posts for #{active_topics.count} active topics: #{active_topics.map(&:name).join(', ')}"

      active_topics.each do |topic|
        # 2. Select Topic-Specific Data
        # Check if topic name contains keyword
        matched_category = topic_images.keys.find { |k| topic.name.downcase.include?(k) }
        
        if matched_category
          image = topic_images[matched_category].sample
          puts "🎯 Matched topic '#{topic.name}' with category '#{matched_category}'"
        else
          image = default_images.sample
        end

        user = USERS.sample
        caption = "#{CAPTIONS.sample} ##{topic.name}"
        
        # 3. Create Post via Webhook
        begin
          uri = URI.parse("http://localhost:3000/webhooks/instagram")
          http = Net::HTTP.new(uri.host, uri.port)
          request = Net::HTTP::Post.new(uri.path, {'Content-Type' => 'application/json'})
          
          payload = {
            topic_name: topic.name,
            caption: caption,
            image_url: image,
            instagram_id: "webhook_sim_#{Time.now.to_f}_#{topic.id}",
            username: user[:username],
            avatar_url: user[:avatar]
          }
          
          request.body = payload.to_json
          response = http.request(request)

          if response.code == "200"
            puts "✅ Webhook sent for ##{topic.name} (Category: #{matched_category || 'random'})"
          else
            puts "❌ Webhook failed for ##{topic.name}: #{response.body}"
          end
        rescue => e
          puts "❌ Error sending webhook for #{topic.name}: #{e.message}"
        end
      end
      
      # 4. Wait 15 seconds before next batch
      sleep 15
    end
  end
end
