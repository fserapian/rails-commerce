require "test_helper"

module Admin
  class ProductsControllerTest < ActionDispatch::IntegrationTest
    setup do
      @auth_header = {
        "HTTP_AUTHORIZATION" => ActionController::HttpAuthentication::Basic.encode_credentials("admin", "password")
      }
    end

    test "requires authentication" do
      get admin_products_path

      assert_response :unauthorized
      assert_includes response.headers["WWW-Authenticate"], "Rails Commerce Admin"
    end

    test "admin root redirects to products after authentication" do
      get admin_root_path, headers: @auth_header

      assert_redirected_to admin_products_path
    end

    test "allows valid admin credentials" do
      get admin_products_path, headers: @auth_header

      assert_response :success
      assert_select "h1", text: "Products"
      assert_select "p", text: products(:hoodie).name
    end

    test "rejects invalid admin credentials" do
      get admin_products_path,
        headers: {
          "HTTP_AUTHORIZATION" => ActionController::HttpAuthentication::Basic.encode_credentials("wrong", "credentials")
        }

      assert_response :unauthorized
    end

    test "creates a product" do
      assert_difference("Product.count", 1) do
        post admin_products_path,
          params: { product: valid_product_attributes },
          headers: @auth_header
      end

      product = Product.order(:created_at).last
      assert_redirected_to admin_products_path
      assert_equal "Linen Overshirt", product.name
      assert_equal 7400, product.price_cents
      assert_equal 5, product.inventory_count
    end

    test "renders validation errors for invalid product" do
      assert_no_difference("Product.count") do
        post admin_products_path,
          params: { product: valid_product_attributes.merge(name: "", price_cents: -1) },
          headers: @auth_header
      end

      assert_response :unprocessable_entity
      assert_select "h2", text: /errors stopped this product/
      assert_select "li", text: "Name can't be blank"
      assert_select "li", text: "Price cents must be greater than or equal to 0"
    end

    test "updates a product" do
      patch admin_product_path(products(:hoodie)),
        params: { product: { price_cents: 7200, inventory_count: 9 } },
        headers: @auth_header

      assert_redirected_to admin_products_path
      products(:hoodie).reload
      assert_equal 7200, products(:hoodie).price_cents
      assert_equal 9, products(:hoodie).inventory_count
    end

    test "deletes a product" do
      assert_difference("Product.count", -1) do
        delete admin_product_path(products(:sold_out_jacket)), headers: @auth_header
      end

      assert_redirected_to admin_products_path
    end

    private

    def valid_product_attributes
      {
        name: "Linen Overshirt",
        short_description: "Breathable button-up layer",
        description: "A lightweight overshirt made for warm days and easy layering.",
        price_cents: 7400,
        inventory_count: 5,
        image_url: "https://images.unsplash.com/photo-1520975954732-35dd22299614"
      }
    end
  end
end
