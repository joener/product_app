require 'rails_helper'

RSpec.describe Checkout, type: :service do
  let(:checkout) { Checkout.new }

  before do
    Product.create!(code: 'GR1', name: 'Green Tea', price: 3.11)
    Product.create!(code: 'SR1', name: 'Strawberries', price: 5.00)
    Product.create!(code: 'CF1', name: 'Coffee', price: 11.23)
  end

  describe '#scan' do
    it 'adds a product to the cart' do
      result = checkout.scan('GR1')
      expect(result).to be true
      expect(checkout.items.size).to eq(1)
      expect(checkout.items.first.product.code).to eq('GR1')
      expect(checkout.items.first.quantity).to eq(1)
    end

    it 'increases quantity for existing products' do
      checkout.scan('GR1')
      checkout.scan('GR1')

      expect(checkout.items.size).to eq(1)
      expect(checkout.items.first.quantity).to eq(2)
    end

    it 'returns false for invalid products' do
      result = checkout.scan('INVALID')
      expect(result).to be false
    end
  end

  describe '#total' do
    it 'calculates GR1,SR1,GR1,GR1,CF1 = 22.45' do
      checkout.scan('GR1')
      checkout.scan('SR1')
      checkout.scan('GR1')
      checkout.scan('GR1')
      checkout.scan('CF1')

      expect(checkout.total).to eq(22.45)
    end

    it 'calculates GR1,GR1 = 3.11' do
      checkout.scan('GR1')
      checkout.scan('GR1')

      expect(checkout.total).to eq(3.11)
    end

    it 'calculates SR1,SR1,GR1,SR1 = 16.61' do
      checkout.scan('SR1')
      checkout.scan('SR1')
      checkout.scan('GR1')
      checkout.scan('SR1')

      expect(checkout.total).to eq(16.61)
    end

    it 'calculates GR1,CF1,SR1,CF1,CF1 = 30.57' do
      checkout.scan('GR1')
      checkout.scan('CF1')
      checkout.scan('SR1')
      checkout.scan('CF1')
      checkout.scan('CF1')

      expect(checkout.total).to eq(30.57)
    end

    it 'returns 0 for empty cart' do
      expect(checkout.total).to eq(0.0)
    end
  end

  describe '#remove_item' do
    it 'removes one item when multiple exist' do
      checkout.scan('GR1')
      checkout.scan('GR1')

      result = checkout.remove_item('GR1')
      expect(result).to be true
      expect(checkout.items.first.quantity).to eq(1)
    end

    it 'removes item completely when only one exists' do
      checkout.scan('GR1')

      result = checkout.remove_item('GR1')
      expect(result).to be true
      expect(checkout.items).to be_empty
    end

    it 'returns false for non-existent items' do
      result = checkout.remove_item('INVALID')
      expect(result).to be false
    end
  end

  describe '#remove_all_items' do
    it 'removes all items of a product' do
      checkout.scan('GR1')
      checkout.scan('GR1')
      checkout.scan('GR1')
      checkout.scan('SR1')

      result = checkout.remove_all_items('GR1')
      expect(result).to be true
      expect(checkout.items.size).to eq(1)
      expect(checkout.items.first.product.code).to eq('SR1')
    end

    it 'removes single item completely' do
      checkout.scan('GR1')
      checkout.scan('SR1')

      result = checkout.remove_all_items('GR1')
      expect(result).to be true
      expect(checkout.items.size).to eq(1)
      expect(checkout.items.first.product.code).to eq('SR1')
    end

    it 'returns false for non-existent items' do
      result = checkout.remove_all_items('INVALID')
      expect(result).to be false
    end

    it 'updates total correctly after removing all items' do
      checkout.scan('GR1')
      checkout.scan('GR1')
      checkout.scan('SR1')

      initial_total = checkout.total
      checkout.remove_all_items('GR1')

      expect(checkout.total).to eq(5.00)
      expect(checkout.total).to be < initial_total
    end
  end

  describe '#clear' do
    it 'empties the cart' do
      checkout.scan('GR1')
      checkout.scan('SR1')

      checkout.clear
      expect(checkout.items).to be_empty
      expect(checkout.total).to eq(0.0)
    end
  end
end
