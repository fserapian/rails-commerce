require "test_helper"

class CartsControllerTest < ActionDispatch::IntegrationTest
  test "clears the cart" do
    post cart_items_path(product_id: products(:hoodie).id)

    delete cart_path

    assert_redirected_to cart_path
    follow_redirect!
    assert_response :success
    assert_select "#cart_count", text: "0"
    assert_select "h2", text: "Your cart is empty"
    assert_select "div", text: /Cart cleared\./
  end
end
