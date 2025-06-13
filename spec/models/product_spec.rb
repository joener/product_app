# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Product, type: :model do
  describe 'validations' do
    it 'requires a code' do
      product = Product.new(name: 'Test Product', price: 1.99)
      expect(product).not_to be_valid
      expect(product.errors[:code]).to include("can't be blank")
    end

    it 'requires unique code' do
      Product.create!(code: 'TEST', name: 'First Product', price: 1.99)
      duplicate = Product.new(code: 'TEST', name: 'Second Product', price: 2.99)
      expect(duplicate).not_to be_valid
    end

    it 'requires a name' do
      product = Product.new(code: 'TEST', price: 1.99)
      expect(product).not_to be_valid
    end

    it 'requires positive price' do
      product = Product.new(code: 'TEST', name: 'Test Product', price: -1)
      expect(product).not_to be_valid
    end
  end

  describe '.create_default_products' do
    it 'creates the three products' do
      expect { Product.create_default_products }.to change { Product.count }.by(3)

      green_tea = Product.find_by(code: 'GR1')
      expect(green_tea.name).to eq('Green Tea')
      expect(green_tea.price).to eq(3.11)
    end
  end
end
