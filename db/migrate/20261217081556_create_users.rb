class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :name
      t.string :email
      t.string :password_digest
      t.integer :role, default: 0
      t.boolean :active, default: false
      t.string :mobile_number
      t.timestamps
    end
  end
end
