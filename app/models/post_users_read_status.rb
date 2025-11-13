class PostUsersReadStatus < ApplicationRecord
  self.table_name = "post_users_read_statuses"
  belongs_to :user
  belongs_to :post
end
