class CreateEvents < ActiveRecord::Migration[8.0]
  def change
    create_table :events do |t|
      t.string :name
      t.date :date_start
      t.date :date_end
      t.string :city
      t.string :state
      t.string :country

      t.timestamps
    end
  end
end
