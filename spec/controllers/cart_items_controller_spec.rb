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
      # Add multiple items to cart
      post :create, params: { product_code: 'GR1' }
      post :create, params: { product_code: 'GR1' }
      post :create, params: { product_code: 'GR1' }
    end

    context 'removing one item' do
      it 'redirects after removing item' do
        delete :destroy, params: { id: 'GR1' }
        expect(response).to redirect_to(root_path)
      end

      it 'decreases quantity by one' do
        delete :destroy, params: { id: 'GR1' }

        cart_data = session[:checkout_data]
        gr1_item = cart_data['items'].find { |item| item['product_code'] == 'GR1' }
        expect(gr1_item['quantity']).to eq(2)
      end

      it 'shows correct flash message' do
        delete :destroy, params: { id: 'GR1' }
        expect(flash[:notice]).to eq('Item removed from cart')
      end
    end

    context 'removing all items' do
      it 'redirects after removing all items' do
        delete :destroy, params: { id: 'GR1', remove_all: 'true' }
        expect(response).to redirect_to(root_path)
      end

      it 'removes all items of that product' do
        delete :destroy, params: { id: 'GR1', remove_all: 'true' }

        cart_data = session[:checkout_data]
        expect(cart_data['items']).to be_empty
      end

      it 'shows correct flash message' do
        delete :destroy, params: { id: 'GR1', remove_all: 'true' }
        expect(flash[:notice]).to eq('All items removed from cart')
      end
    end

    context 'removing non-existent item' do
      it 'handles removing single non-existent item' do
        delete :destroy, params: { id: 'INVALID' }
        expect(response).to redirect_to(root_path)
        expect(flash[:alert]).to eq('Unable to remove item from cart')
      end

      it 'handles removing all non-existent items' do
        delete :destroy, params: { id: 'INVALID', remove_all: 'true' }
        expect(response).to redirect_to(root_path)
        expect(flash[:alert]).to eq('Unable to remove items from cart')
      end
    end
  end
end
