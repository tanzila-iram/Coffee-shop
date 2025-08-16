class Item < ApplicationRecord
  # Self-referential association for paired items
  belongs_to :paired_item, class_name: 'Item', optional: true

  has_many :order_items
  has_many :orders, through: :order_items
end
