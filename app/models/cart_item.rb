# frozen_string_literal: true

class CartItem
  attr_accessor :product, :quantity

  def initialize(product, quantity = 1)
    @product = product
    @quantity = quantity
  end

  def price
    product.price
  end

  def total
    quantity * price
  end
end
