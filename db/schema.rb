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

ActiveRecord::Schema[8.1].define(version: 2026_03_11_131100) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "airplanes", force: :cascade do |t|
    t.bigint "company_id", null: false
    t.datetime "created_at", null: false
    t.string "model", null: false
    t.integer "seats_number", null: false
    t.datetime "updated_at", null: false
    t.index ["company_id"], name: "index_airplanes_on_company_id"
  end

  create_table "airports", force: :cascade do |t|
    t.string "country", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_airports_on_name"
  end

  create_table "bookings", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "customer_id", null: false
    t.bigint "flight_id", null: false
    t.string "payment_method", default: "paypal_express", null: false
    t.string "payment_reference"
    t.string "status", default: "pending", null: false
    t.integer "total_amount", null: false
    t.datetime "updated_at", null: false
    t.index ["customer_id"], name: "index_bookings_on_customer_id"
    t.index ["flight_id"], name: "index_bookings_on_flight_id"
    t.index ["payment_reference"], name: "index_bookings_on_payment_reference", unique: true
    t.index ["status"], name: "index_bookings_on_status"
  end

  create_table "companies", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_companies_on_name", unique: true
  end

  create_table "customers", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.string "first_name", null: false
    t.string "identification_number", null: false
    t.string "last_name", null: false
    t.string "phone"
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_customers_on_email", unique: true
    t.index ["identification_number"], name: "index_customers_on_identification_number", unique: true
  end

  create_table "flights", force: :cascade do |t|
    t.bigint "airplane_id", null: false
    t.bigint "airport_from_id", null: false
    t.bigint "airport_to_id", null: false
    t.datetime "arrival_time", null: false
    t.datetime "created_at", null: false
    t.bigint "customer_id", null: false
    t.datetime "departure_time", null: false
    t.datetime "updated_at", null: false
    t.index ["airplane_id"], name: "index_flights_on_airplane_id"
    t.index ["airport_from_id", "airport_to_id", "departure_time"], name: "idx_flights_route_departure"
    t.index ["airport_from_id"], name: "index_flights_on_airport_from_id"
    t.index ["airport_to_id"], name: "index_flights_on_airport_to_id"
    t.index ["customer_id"], name: "index_flights_on_customer_id"
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "customer_id"
    t.string "email", null: false
    t.string "password", null: false
    t.datetime "updated_at", null: false
    t.string "user_type", null: false
    t.index ["customer_id"], name: "index_users_on_customer_id"
    t.index ["email"], name: "index_users_on_email", unique: true
  end

  add_foreign_key "airplanes", "companies"
  add_foreign_key "bookings", "customers"
  add_foreign_key "bookings", "flights"
  add_foreign_key "flights", "airplanes"
  add_foreign_key "flights", "airports", column: "airport_from_id"
  add_foreign_key "flights", "airports", column: "airport_to_id"
  add_foreign_key "flights", "customers"
  add_foreign_key "users", "customers"
end
