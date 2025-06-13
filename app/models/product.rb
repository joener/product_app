# frozen_string_literal: true

class Product < ApplicationRecord
  validates :code, presence: true, uniqueness: true
  validates :name, presence: true
  validates :price, presence: true, numericality: { greater_than: 0 }

  def self.create_default_products
    products = [
      { code: "GR1", name: "Green Tea", price: 3.11 },
      { code: "SR1", name: "Strawberries", price: 5.00 },
      { code: "CF1", name: "Coffee", price: 11.23 }
    ]

    products.each do |product_attrs|
      find_or_create_by(code: product_attrs[:code]) do |product|
        product.name = product_attrs[:name]
        product.price = product_attrs[:price]
      end
    end
  end
end
