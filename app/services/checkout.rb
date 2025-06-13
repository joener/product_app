# frozen_string_literal: true

require "set"

class Checkout
  def initialize
    @cart_items = []
    @pricing_rules = create_pricing_rules
  end

  def scan(product_code)
    product = Product.find_by(code: product_code)
    return false unless product

    existing_item = find_item(product_code)

    if existing_item
      existing_item.quantity += 1
    else
      @cart_items << CartItem.new(product, 1)
    end

    true
  end

  def remove_item(product_code)
    item = find_item(product_code)
    return false unless item

    if item.quantity > 1
      item.quantity -= 1
    else
      @cart_items.delete(item)
    end

    true
  end

  def remove_all_items(product_code)
    item = find_item(product_code)
    return false unless item

    @cart_items.delete(item)
    true
  end

  def clear
    @cart_items.clear
  end

  def items
    @cart_items.dup
  end

  def total
    calculate_cart_total.round(2)
  end

  private

  def find_item(product_code)
    @cart_items.find { |item| item.product.code == product_code }
  end

  def create_pricing_rules
    [
      BuyOneGetOneFreeRule.new("GR1"),
      BulkDiscountRule.new("SR1", 3, 4.50),
      VolumeDiscountRule.new("CF1", 3, 2.0/3.0)
    ]
  end

  def calculate_cart_total
    total_price = 0.0
    products_with_rules = Set.new

    # Apply special pricing rules
    @pricing_rules.each do |rule|
      next if products_with_rules.include?(rule.product_code)

      total_price += rule.calculate_total(@cart_items)
      products_with_rules.add(rule.product_code)
    end

    # Add regular pricing for products without special rules
    @cart_items.each do |item|
      unless products_with_rules.include?(item.product.code)
        total_price += item.total
      end
    end

    total_price
  end
end
