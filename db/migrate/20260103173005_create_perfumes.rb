class CreatePerfumes < ActiveRecord::Migration[8.1]
  def change
    create_table :perfumes do |t|
      t.string :question

      t.timestamps
    end
  end
end
