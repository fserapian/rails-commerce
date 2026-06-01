module Admin
  class ProductsController < BaseController
    before_action :set_product, only: %i[edit update destroy]

    def index
      @products = Product.order(:name)
    end

    def new
      @product = Product.new
    end

    def create
      @product = Product.new(product_params)

      if @product.save
        redirect_to admin_products_path, notice: "#{@product.name} was created."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @product.update(product_params)
        redirect_to admin_products_path, notice: "#{@product.name} was updated."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @product.destroy

      redirect_to admin_products_path, notice: "#{@product.name} was deleted."
    end

    private

    def set_product
      @product = Product.find(params[:id])
    end

    def product_params
      params.require(:product).permit(:name, :short_description, :description, :price_cents, :inventory_count, :image_url)
    end
  end
end
