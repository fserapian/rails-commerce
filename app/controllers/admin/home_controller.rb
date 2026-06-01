module Admin
  class HomeController < BaseController
    def index
      redirect_to admin_products_path
    end
  end
end
