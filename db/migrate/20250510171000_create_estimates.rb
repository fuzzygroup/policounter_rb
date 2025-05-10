class CreateEstimates < ActiveRecord::Migration[8.0]
  def change
    create_table :estimates do |t|
      t.references :event, foreign_key: true
      t.references :estimate_type, foreign_key: true
      t.references :user, foreign_key: true
      t.integer :metric
      t.datetime :estimate_at
      t.float :confidence
      t.string :ip_address
      t.string :user_agent

      t.timestamps
    end
  end
end
