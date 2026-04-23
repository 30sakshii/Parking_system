class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :user_name, null: false
      t.string :mob_no, null: false
      t.string :email, null: false
      t.string :vehicle_no, null: false
      t.integer :role, default: 0
      t.integer :status, default: 0    

      t.timestamps
    end
  end
end
