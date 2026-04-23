# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_04_23_135827) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "bookings", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.date "end_date", null: false
    t.bigint "parking_id", null: false
    t.date "start_date", null: false
    t.integer "status", default: 0
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["parking_id"], name: "index_bookings_on_parking_id"
    t.index ["user_id"], name: "index_bookings_on_user_id"
  end

  create_table "city_locations", force: :cascade do |t|
    t.string "city_name"
    t.datetime "created_at", null: false
    t.string "location_name"
    t.integer "status", default: 0
    t.datetime "updated_at", null: false
  end

  create_table "parkings", force: :cascade do |t|
    t.integer "bike_price_per_day"
    t.string "building_name", null: false
    t.integer "car_price_per_day"
    t.bigint "city_location_id", null: false
    t.datetime "created_at", null: false
    t.string "floor_name", null: false
    t.integer "status", default: 0
    t.datetime "updated_at", null: false
    t.integer "vehicle_type", default: 0
    t.index ["city_location_id"], name: "index_parkings_on_city_location_id"
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.string "mob_no", null: false
    t.integer "role", default: 0
    t.integer "status", default: 0
    t.datetime "updated_at", null: false
    t.string "user_name", null: false
    t.string "vehicle_no", null: false
  end

  add_foreign_key "bookings", "parkings"
  add_foreign_key "bookings", "users"
  add_foreign_key "parkings", "city_locations"
end
