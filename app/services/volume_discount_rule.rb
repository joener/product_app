# frozen_string_literal: true

class VolumeDiscountRule < PricingRule
  def initialize(product_code, minimum_quantity, discount_multiplier)
    super(product_code)
    @minimum_quantity = minimum_quantity
    @discount_multiplier = discount_multiplier
  end

  def calculate_total(cart_items)
    # Find items that match this product code
    matching_items = cart_items.select { |item| item.product.code == @product_code }
    return 0 if matching_items.empty?

    # Count total quantity
    total_quantity = matching_items.sum(&:quantity)
    regular_price = matching_items.first.price

    if total_quantity >= @minimum_quantity
      # Apply discount to all items
      discounted_price = regular_price * @discount_multiplier
      total_quantity * discounted_price
    else
      # Use regular price
      total_quantity * regular_price
    end
  end
end
