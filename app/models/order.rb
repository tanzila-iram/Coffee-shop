class Order < ApplicationRecord
    has_many :order_items
    has_many :items, through: :order_items

    enum status: { pending: 'pending', paid: 'paid', completed: 'completed' }

     # Method to calculate the total price
     def calculate_total
        total = order_items.inject(0) do |sum, order_item|
          item_price = order_item.item.price
          tax = item_price * order_item.item.tax_rate
    
          # If the item is free when ordered with its paired item, skip the price calculation
          if item_free_with_paired_item?(order_item)
            item_price = 0
            tax = 0
          end
    
          discount = apply_discount(order_item)
    
          # Calculate item price with tax and discount
          sum + ((item_price + tax - discount) * order_item.quantity)
        end
        update(total_price: total)
      end
    
      private
    
      # Determine if the item is free because it was ordered with its paired item
      def item_free_with_paired_item?(order_item)
        paired_item = order_item.item.paired_item
    
        # Check if the paired item exists and if it is in the current order
        paired_item && items.include?(paired_item)
      end
    
      # Apply discount logic
      def apply_discount(order_item)
        # Example: 10% discount if the item is marked for discount
        order_item.item.discount ? (0.10 * order_item.item.price) : 0
      end
end
