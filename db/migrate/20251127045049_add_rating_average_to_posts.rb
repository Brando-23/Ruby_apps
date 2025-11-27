class AddRatingAverageToPosts < ActiveRecord::Migration[6.1]
  def change
    add_column :posts, :rating_average, :float, default: 0
  end
end
