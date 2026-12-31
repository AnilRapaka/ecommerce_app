class CreateProductVariants < ActiveRecord::Migration[8.1]
  def change
    create_table :product_variants do |t|
      t.string :sku, null: false
      t.decimal :price, precision: 10, scale: 2, null: false
      t.json :attributes, null: false
      t.references :product, null: false, foreign_key: true
      t.boolean :is_active, null: false, default: true
      t.timestamps
    end
  end
end
