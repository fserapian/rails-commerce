class CartItemsController < ApplicationController
  before_action :set_product

  def create
    if @product.in_stock?
      current_cart.add(@product)
      persist_cart
      flash.now[:notice] = "#{@product.name} was added to your cart."
    else
      flash.now[:alert] = "#{@product.name} is sold out."
    end

    respond_to_cart_change
  end

  def update
    current_cart.update(@product, params[:quantity])
    persist_cart
    flash.now[:notice] = "Cart updated."

    respond_to_cart_change
  end

  def destroy
    current_cart.remove(@product)
    persist_cart
    flash.now[:notice] = "#{@product.name} was removed from your cart."

    respond_to_cart_change
  end

  private

  def set_product
    @product = Product.find(params[:product_id])
  end

  def respond_to_cart_change
    respond_to do |format|
      format.turbo_stream { render "carts/update" }
      format.html { redirect_back fallback_location: cart_path }
    end
  end
end
