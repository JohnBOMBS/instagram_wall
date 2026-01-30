# scripts/stability_monitor.rb
topic_name = "long_run_test"
puts "--- Starting Stability Monitor for '#{topic_name}' ---"

# 1. Activate Topic
t = Topic.find_or_create_by(name: topic_name)
t.touch # Ensure it's active
puts "[0s] Topic Active. Initial Posts: #{t.posts.count}"

# 2. Monitor Loop (4 cycles = 60 seconds)
4.times do |i|
  sleep 16 # Wait slightly more than 15s simulation interval
  
  t.reload
  # Keep topic active (simulate user presence)
  t.touch 
  
  new_count = t.posts.count
  puts "[#{(i+1)*15}s] Check #{i+1}: Total Posts = #{new_count}"
end

puts "--- Stability Test Completed ---"
puts "Result: #{Topic.find_by(name: topic_name).posts.count} posts generated in 1 minute."
