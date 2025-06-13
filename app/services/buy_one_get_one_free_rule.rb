# frozen_string_literal: true

class BuyOneGetOneFreeRule < PricingRule
  def calculate_total(cart_items)
    # Find items that match this product code
    matching_items = cart_items.select { |item| item.product.code == @product_code }
    return 0 if matching_items.empty?

    # Count total quantity
    total_quantity = matching_items.sum(&:quantity)
    price_per_item = matching_items.first.price

    # Pay for every other item (buy 1 get 1 free)
    items_to_pay_for = (total_quantity + 1) / 2
    items_to_pay_for * price_per_item
  end
end
