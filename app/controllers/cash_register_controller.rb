# frozen_string_literal: true

class CashRegisterController < ApplicationController
  def index
    @products = Product.all.order(:code)
    @checkout = current_checkout
    @cart_items = @checkout.items
    @total = @checkout.total
  end

  def clear_cart
    current_checkout.clear
    session.delete(:checkout_data)
    redirect_to root_path, notice: "Cart has been cleared"
  end
end
