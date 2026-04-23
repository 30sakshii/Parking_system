class CreateParkings < ActiveRecord::Migration[8.1]
  def change
    create_table :parkings do |t|
      t.string :building_name, null: false
      t.string :floor_name, null: false
      t.integer :vehicle_type, default: 0
      t.integer :status, default: 0
      t.references :city_location, null: false, foreign_key: true

      t.timestamps
    end
  end
end
