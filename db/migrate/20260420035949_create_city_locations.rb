class CreateCityLocations < ActiveRecord::Migration[8.1]
  def change
    create_table :city_locations do |t|
      t.string :city_name
      t.string :location_name
      t.integer :status, default: 0

      t.timestamps
    end
  end
end
