class OrderReadyJob < ApplicationJob
  queue_as :default

  def perform(order_id)
    order = Order.find(order_id)
    if order.update(status: 'completed')
      puts "Order #{order_id} has been marked as completed."
    else
      puts "Failed to update order status."
    end
  end
end
