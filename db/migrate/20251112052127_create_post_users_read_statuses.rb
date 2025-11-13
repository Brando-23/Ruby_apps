class CreatePostUsersReadStatuses < ActiveRecord::Migration[6.1]
  def change
    create_table :post_users_read_statuses do |t|
      t.references :user, null: false, foreign_key: true
      t.references :post, null: false, foreign_key: true

      t.timestamps
    end
    add_index :post_users_read_statuses, [:user_id,:post_id], unique: true
  end
end
