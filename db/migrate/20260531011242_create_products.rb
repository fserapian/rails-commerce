class CreateProducts < ActiveRecord::Migration[8.1]
  def change
    create_table :products do |t|
      t.string :name, null: false
      t.string :short_description, null: false
      t.text :description, null: false
      t.integer :price_cents, null: false
      t.integer :inventory_count, null: false, default: 0
      t.string :image_url, null: false

      t.timestamps
    end

    add_index :products, :name, unique: true
  end
end
