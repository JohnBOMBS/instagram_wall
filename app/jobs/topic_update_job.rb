class TopicUpdateJob < ApplicationJob
  queue_as :default

  def perform(topic_id)
    topic = Topic.find_by(id: topic_id)
    return unless topic

    # Use MockFetcher for now, switch to generic InstagramFetcher later
    # or make it configurable strategies
    # Choose strategy based on configuration
    if ENV['USE_REAL_INSTAGRAM_API'] == 'true'
      fetcher = OfficialInstagramFetcher.new(topic.id)
    else
      fetcher = MockFetcher.new(topic.id) 
    end
    
    fetcher.fetch

    # Reschedule itself to run again in 10 seconds (for demo purposes)
    # In production, distinct periodic job scheduler like cron/sidekiq-cron is better
    # But for this simple wall, self-rescheduling works.
    TopicUpdateJob.set(wait: 5.seconds).perform_later(topic.id)
  end
end
