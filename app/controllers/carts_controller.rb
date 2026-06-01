class CartsController < ApplicationController
  def show
  end

  def destroy
    current_cart.clear
    persist_cart

    redirect_to cart_path, notice: "Cart cleared."
  end
end
