class CreateBookings < ActiveRecord::Migration[8.1]
  def change
    create_table :bookings do |t|
      t.references :customer, null: false, foreign_key: true
      t.references :flight, null: false, foreign_key: true
      t.integer :total_amount, null: false
      t.string :status, null: false, default: "pending"
      t.string :payment_method, null: false, default: "paypal_express"
      t.string :payment_reference

      t.timestamps
    end

    add_index :bookings, :status
    add_index :bookings, :payment_reference, unique: true
  end
end