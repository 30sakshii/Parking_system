class CreateBookings < ActiveRecord::Migration[8.1]
  def change
    create_table :bookings do |t|
      
      t.date :start_date, null: false
      t.date :end_date, null: false
      t.integer :status, default: 0
      t.references :parking, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
