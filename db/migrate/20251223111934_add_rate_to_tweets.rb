class AddRateToTweets < ActiveRecord::Migration[8.1]
  def change
    add_column :tweets, :rate, :integer
  end
end
