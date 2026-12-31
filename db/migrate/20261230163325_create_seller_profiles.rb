class CreateSellerProfiles < ActiveRecord::Migration[8.1]
  def change
    create_table :seller_profiles do |t|
      t.string :store_name, null: false
      t.string :business_email, null: false
      t.string :business_phone, null: false
      t.json :business_address, null: false
      t.references :user, null: false, foreign_key: true
      t.integer :status, null: false, default: 0
      t.timestamps
    end
  end
end
