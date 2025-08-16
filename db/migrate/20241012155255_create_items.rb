class CreateItems < ActiveRecord::Migration[6.1]
  def change
    create_table :items do |t|
      t.string :name
      t.text :description
      t.decimal :price
      t.decimal :tax_rate
      t.boolean :discount

      t.timestamps
    end
  end
end
