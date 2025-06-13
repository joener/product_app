# frozen_string_literal: true

class CartItemsController < ApplicationController
  def create
    product_code = params[:product_code]

    if current_checkout.scan(product_code)
      save_checkout_to_session
      redirect_to root_path, notice: "Product added to cart"
    else
      redirect_to root_path, alert: "Unable to add product to cart"
    end
  end

  def destroy
    product_code = params[:id]
    remove_all = params[:remove_all] == "true"

    if remove_all
      # Remove all items of this product
      if current_checkout.remove_all_items(product_code)
        save_checkout_to_session
        redirect_to root_path, notice: "All items removed from cart"
      else
        redirect_to root_path, alert: "Unable to remove items from cart"
      end
    else
      # Remove one item
      if current_checkout.remove_item(product_code)
        save_checkout_to_session
        redirect_to root_path, notice: "Item removed from cart"
      else
        redirect_to root_path, alert: "Unable to remove item from cart"
      end
    end
  end
end
