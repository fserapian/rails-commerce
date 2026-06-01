require "test_helper"

class ProductTest < ActiveSupport::TestCase
  test "valid fixture product" do
    assert products(:hoodie).valid?
  end

  test "requires product content fields" do
    product = Product.new

    assert_not product.valid?
    assert_includes product.errors[:name], "can't be blank"
    assert_includes product.errors[:short_description], "can't be blank"
    assert_includes product.errors[:description], "can't be blank"
    assert_includes product.errors[:image_url], "can't be blank"
  end

  test "requires non-negative integer pricing and inventory" do
    product = products(:hoodie)
    product.price_cents = -1
    product.inventory_count = -1

    assert_not product.valid?
    assert_includes product.errors[:price_cents], "must be greater than or equal to 0"
    assert_includes product.errors[:inventory_count], "must be greater than or equal to 0"
  end

  test "available_first orders stocked products by name before sold out products" do
    assert_equal [ products(:tee), products(:hoodie), products(:sold_out_jacket) ], Product.available_first.to_a
  end

  test "in_stock reflects inventory" do
    assert_predicate products(:hoodie), :in_stock?
    assert_not products(:sold_out_jacket).in_stock?
  end
end
