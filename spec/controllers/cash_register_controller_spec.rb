# frozen_string_literal: true

require 'rails_helper'

RSpec.describe CashRegisterController, type: :controller do
  before do
    Product.create!(code: 'GR1', name: 'Green Tea', price: 3.11)
    Product.create!(code: 'SR1', name: 'Strawberries', price: 5.00)
    Product.create!(code: 'CF1', name: 'Coffee', price: 11.23)
  end

  describe 'GET #index' do
    it 'works' do
      get :index
      expect(response).to be_successful
    end

    it 'shows products' do
      get :index
      expect(assigns(:products).count).to eq(3)
    end

    it 'has empty cart' do
      get :index
      expect(assigns(:cart_items)).to be_empty
      expect(assigns(:total)).to eq(0.0)
    end
  end

  describe 'POST #clear_cart' do
    it 'clears cart' do
      post :clear_cart
      expect(response).to redirect_to(root_path)
      expect(flash[:notice]).to eq('Cart has been cleared')
    end
  end
end
