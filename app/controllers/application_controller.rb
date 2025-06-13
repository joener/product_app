# frozen_string_literal: true

class ApplicationController < ActionController::Base
  protect_from_forgery with: :exception

  private

  def current_checkout
    @current_checkout ||= begin
      if session[:checkout_data] && session[:checkout_data]["items"]
        restore_checkout_from_session
      else
        Checkout.new
      end
    end
  end

  def save_checkout_to_session
    session[:checkout_data] = {
      "items" => current_checkout.items.map do |item|
        {
          "product_code" => item.product.code,
          "quantity" => item.quantity
        }
      end
    }
  end

  def restore_checkout_from_session
    checkout = Checkout.new

    session[:checkout_data]["items"].each do |item_data|
      item_data["quantity"].times do
        checkout.scan(item_data["product_code"])
      end
    end

    checkout
  end
end
