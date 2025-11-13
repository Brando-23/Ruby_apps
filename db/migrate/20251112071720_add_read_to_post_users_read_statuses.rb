class AddReadToPostUsersReadStatuses < ActiveRecord::Migration[6.1]
  def change
    add_column :post_users_read_statuses, :read, :boolean, default: false
  end
end
