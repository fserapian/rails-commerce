require "test_helper"

class CartTest < ActiveSupport::TestCase
  test "normalizes stored items to positive integer quantities" do
    cart = Cart.new(products(:hoodie).id => "2", products(:tee).id => "0", "missing" => "-1")

    assert_equal 2, cart.quantity_for(products(:hoodie))
    assert_equal 0, cart.quantity_for(products(:tee))
    assert_equal({ products(:hoodie).id.to_s => 2 }, cart.to_h)
  end

  test "adds products without exceeding inventory" do
    cart = Cart.new

    cart.add(products(:hoodie), 10)

    assert_equal products(:hoodie).inventory_count, cart.quantity_for(products(:hoodie))
  end

  test "updates and removes product quantities" do
    cart = Cart.new
    cart.add(products(:hoodie), 2)

    cart.update(products(:hoodie), 1)
    assert_equal 1, cart.quantity_for(products(:hoodie))

    cart.update(products(:hoodie), 0)
    assert cart.empty?
  end

  test "clears all items" do
    cart = Cart.new
    cart.add(products(:hoodie), 2)
    cart.add(products(:tee), 1)

    cart.clear

    assert cart.empty?
    assert_equal({}, cart.to_h)
  end

  test "calculates count, subtotal, and total" do
    cart = Cart.new
    cart.add(products(:hoodie), 2)
    cart.add(products(:tee), 1)

    assert_equal 3, cart.count
    assert_equal 16800, cart.subtotal_cents
    assert_equal 16800, cart.total_cents
  end

  test "ignores deleted products when building line items" do
    cart = Cart.new(products(:hoodie).id => 1, "999999" => 2)

    assert_equal [ products(:hoodie) ], cart.line_items.map(&:product)
  end
end
