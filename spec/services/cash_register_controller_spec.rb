# frozen_string_literal: true

require 'rails_helper'

RSpec.describe CashRegisterController, type: :controller do
  before do
    Product.create!(code: 'GR1', name: 'Green Tea', price: 3.11)
    Product.create!(code: 'SR1', name: 'Strawberries', price: 5.00)
    Product.create!(code: 'CF1', name: 'Coffee', price: 11.23)
  end

  describe 'GET #index' do
    it 'returns success' do
      get :index
      expect(response).to be_successful
    end

    it 'shows all products' do
      get :index
      expect(assigns(:products)).to match_array(Product.all)
    end

    it 'has a checkout' do
      get :index
      expect(assigns(:checkout)).to be_a(Checkout)
    end
  end

  describe 'POST #clear_cart' do
    it 'clears cart and redirects' do
      post :clear_cart
      expect(response).to redirect_to(root_path)
      expect(flash[:notice]).to eq('Cart has been cleared')
    end
  end
end
