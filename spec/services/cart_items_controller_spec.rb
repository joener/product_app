# frozen_string_literal: true

require 'rails_helper'

RSpec.describe CartItemsController, type: :controller do
  before do
    Product.create!(code: 'GR1', name: 'Green Tea', price: 3.11)
  end

  describe 'POST #create' do
    it 'redirects after adding product' do
      post :create, params: { product_code: 'GR1' }
      expect(response).to redirect_to(root_path)
    end

    it 'saves item to session' do
      post :create, params: { product_code: 'GR1' }
      expect(session[:checkout_data]).not_to be_nil
      expect(session[:checkout_data]['items'].size).to eq(1)
    end

    it 'redirects when product not found' do
      post :create, params: { product_code: 'INVALID' }
      expect(response).to redirect_to(root_path)
    end
  end

  describe 'DELETE #destroy' do
    before do
      post :create, params: { product_code: 'GR1' }
    end

    it 'redirects after removing item' do
      delete :destroy, params: { id: 'GR1' }
      expect(response).to redirect_to(root_path)
    end

    it 'removes item from session' do
      delete :destroy, params: { id: 'GR1' }
      expect(session[:checkout_data]['items']).to be_empty
    end
  end
end
