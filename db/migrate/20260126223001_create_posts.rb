class CreatePosts < ActiveRecord::Migration[7.2]
  def change
    create_table :posts do |t|
      t.text :content
      t.string :image_url
      t.string :instagram_id
      t.references :topic, null: false, foreign_key: true

      t.timestamps
    end
    add_index :posts, :instagram_id
  end
end
