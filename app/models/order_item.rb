class OrderItem < ApplicationRecord
  belongs_to :order
  belongs_to :item

  # Define a self-referential relationship to track paired items
  belongs_to :paired_item, class_name: 'Item', optional: true

  # Check if the item becomes free when ordered with another item
  def free_when_ordered_with?(other_item)
    # This checks if the other item is the specific item that makes this one free
    self.paired_item == other_item
  end
end
