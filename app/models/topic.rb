class Topic < ApplicationRecord
  has_many :posts, dependent: :destroy

  validates :name, presence: true, uniqueness: true

  # Broadcast changes to the topics list (optional, if we have a list of topics)
  # after_create_commit -> { broadcast_prepend_to "topics" }
end
