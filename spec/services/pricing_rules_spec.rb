# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Pricing Rules' do
  before do
    @green_tea = Product.create!(code: 'GR1', name: 'Green Tea', price: 3.11)
    @strawberries = Product.create!(code: 'SR1', name: 'Strawberries', price: 5.00)
    @coffee = Product.create!(code: 'CF1', name: 'Coffee', price: 11.23)
  end

  describe BuyOneGetOneFreeRule do
    it 'charges for half the items' do
      rule = BuyOneGetOneFreeRule.new('GR1')

      items = [ CartItem.new(@green_tea, 1) ]
      expect(rule.calculate_total(items)).to eq(3.11)

      items = [ CartItem.new(@green_tea, 2) ]
      expect(rule.calculate_total(items)).to eq(3.11)

      items = [ CartItem.new(@green_tea, 3) ]
      expect(rule.calculate_total(items)).to eq(6.22)
    end

    it 'returns 0 for different products' do
      rule = BuyOneGetOneFreeRule.new('GR1')
      items = [ CartItem.new(@strawberries, 2) ]
      expect(rule.calculate_total(items)).to eq(0)
    end
  end

  describe BulkDiscountRule do
    it 'applies discount when buying 3 or more' do
      rule = BulkDiscountRule.new('SR1', 3, 4.50)

      items = [ CartItem.new(@strawberries, 2) ]
      expect(rule.calculate_total(items)).to eq(10.00)

      items = [ CartItem.new(@strawberries, 3) ]
      expect(rule.calculate_total(items)).to eq(13.50)
    end

    it 'returns 0 for different products' do
      rule = BulkDiscountRule.new('SR1', 3, 4.50)
      items = [ CartItem.new(@green_tea, 3) ]
      expect(rule.calculate_total(items)).to eq(0)
    end
  end

  describe VolumeDiscountRule do
    it 'applies discount when buying 3 or more' do
      rule = VolumeDiscountRule.new('CF1', 3, 2.0/3.0)

      items = [ CartItem.new(@coffee, 2) ]
      expect(rule.calculate_total(items)).to eq(22.46)

      items = [ CartItem.new(@coffee, 3) ]
      expect(rule.calculate_total(items).round(2)).to eq(22.46)
    end

    it 'returns 0 for different products' do
      rule = VolumeDiscountRule.new('CF1', 3, 2.0/3.0)
      items = [ CartItem.new(@green_tea, 3) ]
      expect(rule.calculate_total(items)).to eq(0)
    end
  end
end
