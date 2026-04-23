class AddPricePerDayToParkings < ActiveRecord::Migration[8.1]
  def change
    add_column :parkings, :car_price_per_day, :integer
    add_column :parkings, :bike_price_per_day, :integer
  end
end
