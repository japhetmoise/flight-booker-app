class AddCustomerToUsers < ActiveRecord::Migration[8.1]
  def change
    add_reference :users, :customer, foreign_key: true
  end
end