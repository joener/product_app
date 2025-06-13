# frozen_string_literal: true

class BulkDiscountRule < PricingRule
  def initialize(product_code, minimum_quantity, discounted_price)
    super(product_code)
    @minimum_quantity = minimum_quantity
    @discounted_price = discounted_price
  end

  def calculate_total(cart_items)
    # Find items that match this product code
    matching_items = cart_items.select { |item| item.product.code == @product_code }
    return 0 if matching_items.empty?

    # Count total quantity
    total_quantity = matching_items.sum(&:quantity)

    if total_quantity >= @minimum_quantity
      # Use discounted price for all items
      total_quantity * @discounted_price
    else
      # Use regular price
      total_quantity * matching_items.first.price
    end
  end
end
