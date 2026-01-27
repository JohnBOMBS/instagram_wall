require 'net/http'
require 'json'

class OfficialInstagramFetcher < InstagramFetcher
  BASE_URL = "https://graph.facebook.com/v18.0"

  def fetch
    return unless configured?

    # 0. Get Business Profile Info (User/Avatar)
    @business_profile = get_business_profile

    # STRATEGY 1: Fetch from My Own Media (Instant, Reliable for Sandbox)
    fetch_user_media

    # STRATEGY 2: Fetch from Public Hashtag (Slow, Limited in Sandbox)
    fetch_public_hashtag
  end

  private

  def configured?
    ENV['INSTAGRAM_ACCESS_TOKEN'].present? && ENV['INSTAGRAM_BUSINESS_ID'].present?
  end

  # --- Strategy 1: User Media ---
  def fetch_user_media
    # GET /{business_id}/media
    fields = "id,media_type,media_url,thumbnail_url,caption,permalink,timestamp"
    url = "#{BASE_URL}/#{ENV['INSTAGRAM_BUSINESS_ID']}/media?fields=#{fields}&access_token=#{ENV['INSTAGRAM_ACCESS_TOKEN']}"
    
    response = get_json(url)
    media_items = response['data'] || []

    media_items.each do |item|
      # Filter: Only save if caption contains the topic hashtag
      caption = item['caption'] || ""
      next unless caption.downcase.include?("##{@topic.name.downcase}")

      save_media_item(item)
    end
  rescue => e
    Rails.logger.error "Instagram API Error (fetch_user_media): #{e.message}"
  end

  # --- Strategy 2: Public Hashtag ---
  def fetch_public_hashtag
    hashtag_id = get_hashtag_id(@topic.name)
    return unless hashtag_id

    media_items = get_hashtag_media(hashtag_id)
    media_items.each do |item|
      save_media_item(item)
    end
  end

  # --- Helpers ---
  def save_media_item(item)
    content = item['caption'] || "##{@topic.name}"
    image_url = item['media_type'] == 'VIDEO' ? item['thumbnail_url'] : item['media_url']
    instagram_id = item['id']

    return unless image_url # Skip text-only if any

    username = @business_profile ? @business_profile['username'] : nil
    avatar_url = @business_profile ? @business_profile['profile_picture_url'] : nil

    create_post(instagram_id, image_url, content, username: username, avatar_url: avatar_url)
  end

  def get_business_profile
    # GET /{business_id}?fields=username,profile_picture_url
    url = "#{BASE_URL}/#{ENV['INSTAGRAM_BUSINESS_ID']}?fields=username,profile_picture_url&access_token=#{ENV['INSTAGRAM_ACCESS_TOKEN']}"
    get_json(url)
  rescue => e
    Rails.logger.error "Instagram API Error (get_business_profile): #{e.message}"
    nil
  end

  def get_hashtag_id(tag_name)
    # GET /ig_hashtag_search?user_id={business_id}&q={tag_name}
    url = "#{BASE_URL}/ig_hashtag_search?user_id=#{ENV['INSTAGRAM_BUSINESS_ID']}&q=#{tag_name}&access_token=#{ENV['INSTAGRAM_ACCESS_TOKEN']}"
    response = get_json(url)
    response['data']&.first&.[]('id')
  rescue => e
    Rails.logger.error "Instagram API Error (get_hashtag_id): #{e.message}"
    nil
  end

  def get_hashtag_media(hashtag_id)
    # GET /{hashtag_id}/recent_media?user_id={business_id}&fields=id,media_type,media_url,thumbnail_url,caption
    fields = "id,media_type,media_url,thumbnail_url,caption,permalink"
    url = "#{BASE_URL}/#{hashtag_id}/recent_media?user_id=#{ENV['INSTAGRAM_BUSINESS_ID']}&fields=#{fields}&access_token=#{ENV['INSTAGRAM_ACCESS_TOKEN']}"
    response = get_json(url)
    response['data'] || []
  rescue => e
    Rails.logger.error "Instagram API Error (get_hashtag_media): #{e.message}"
    []
  end

  def get_json(url)
    uri = URI(url)
    res = Net::HTTP.get_response(uri)
    if res.is_a?(Net::HTTPSuccess)
      JSON.parse(res.body)
    else
      Rails.logger.error "Instagram API HTTP Error: #{res.code} #{res.body}"
      {}
    end
  end
end
