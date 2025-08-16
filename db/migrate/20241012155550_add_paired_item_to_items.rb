class AddPairedItemToItems < ActiveRecord::Migration[6.1]
  def change
    add_column :items, :paired_item_id, :integer
  end
end
