# frozen_string_literal: true

class PricingRule
  attr_reader :product_code

  def initialize(product_code)
    @product_code = product_code
  end

  def calculate_total(cart_items)
    raise "Subclass must implement calculate_total method"
  end
end
