require "test_helper"

class CartItemsControllerTest < ActionDispatch::IntegrationTest
  test "adds an in-stock product to the cart" do
    post cart_items_path(product_id: products(:hoodie).id)

    assert_redirected_to cart_path
    follow_redirect!
    assert_response :success
    assert_select "h2", text: products(:hoodie).name
    assert_select "#cart_count", text: "1"
  end

  test "does not add sold out products to the cart" do
    post cart_items_path(product_id: products(:sold_out_jacket).id)

    assert_redirected_to cart_path
    follow_redirect!
    assert_response :success
    assert_select "#cart_count", text: "0"
    assert_select "h2", text: products(:sold_out_jacket).name, count: 0
  end

  test "updates cart item quantity" do
    post cart_items_path(product_id: products(:hoodie).id)

    patch cart_item_path(products(:hoodie)), params: { quantity: 2 }

    assert_redirected_to cart_path
    follow_redirect!
    assert_response :success
    assert_select "#cart_count", text: "2"
    assert_select "input[name='quantity'][value='2']"
  end

  test "removes cart item" do
    post cart_items_path(product_id: products(:hoodie).id)

    delete cart_item_path(products(:hoodie))

    assert_redirected_to cart_path
    follow_redirect!
    assert_response :success
    assert_select "#cart_count", text: "0"
    assert_select "h2", text: "Your cart is empty"
  end
end
