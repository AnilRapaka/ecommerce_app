class CreateProducts < ActiveRecord::Migration[8.1]
  def change
    create_table :products do |t|
      t.string :name, null: false
      t.references :sub_category, null: false, foreign_key: true
      t.references :brand, null: false, foreign_key: true
      t.references :seller_profile, null: false, foreign_key: true
      t.timestamps
    end
  end
end
