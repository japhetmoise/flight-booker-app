class CreateFlightBookingSchema < ActiveRecord::Migration[8.1]
  def change
    create_table :airports do |t|
      t.string :name, null: false
      t.string :country, null: false

      t.timestamps
    end

    create_table :companies do |t|
      t.string :name, null: false

      t.timestamps
    end

    create_table :airplanes do |t|
      t.integer :seats_number, null: false
      t.string :model, null: false
      t.references :company, null: false, foreign_key: true

      t.timestamps
    end

    create_table :customers do |t|
      t.string :first_name, null: false
      t.string :last_name, null: false
      t.string :email, null: false
      t.string :identification_number, null: false
      t.string :phone

      t.timestamps
    end

    create_table :users do |t|
      t.string :email, null: false
      t.string :password, null: false
      t.string :user_type, null: false

      t.timestamps
    end

    create_table :flights do |t|
      t.references :airport_from, null: false, foreign_key: { to_table: :airports }
      t.references :airport_to, null: false, foreign_key: { to_table: :airports }
      t.datetime :departure_time, null: false
      t.datetime :arrival_time, null: false
      t.references :customer, null: false, foreign_key: true
      t.references :airplane, null: false, foreign_key: true

      t.timestamps
    end

    add_index :airports, :name
    add_index :companies, :name, unique: true
    add_index :customers, :email, unique: true
    add_index :customers, :identification_number, unique: true
    add_index :users, :email, unique: true
    add_index :flights, [:airport_from_id, :airport_to_id, :departure_time], name: "idx_flights_route_departure"
  end
end