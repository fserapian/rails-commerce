class ProductsController < ApplicationController
  def index
    @products = Product.available_first
  end

  def show
    @product = Product.find(params[:id])
  end
end
