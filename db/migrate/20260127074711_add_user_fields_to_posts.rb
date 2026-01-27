class AddUserFieldsToPosts < ActiveRecord::Migration[7.2]
  def change
    add_column :posts, :username, :string
    add_column :posts, :avatar_url, :string
  end
end
