class Cart
  LineItem = Data.define(:product, :quantity) do
    def subtotal_cents
      product.price_cents * quantity
    end
  end

  def initialize(items = {})
    @items = items.to_h.transform_keys(&:to_s).transform_values(&:to_i).select { |_id, quantity| quantity.positive? }
  end

  def add(product, quantity = 1)
    product_id = product.id.to_s
    @items[product_id] = [ quantity_for(product) + quantity.to_i, product.inventory_count ].min
  end

  def update(product, quantity)
    product_id = product.id.to_s
    quantity = quantity.to_i

    if quantity.positive?
      @items[product_id] = [ quantity, product.inventory_count ].min
    else
      remove(product)
    end
  end

  def remove(product)
    @items.delete(product.id.to_s)
  end

  def clear
    @items.clear
  end

  def quantity_for(product)
    @items.fetch(product.id.to_s, 0)
  end

  def line_items
    products = Product.where(id: @items.keys).index_by { |product| product.id.to_s }

    @items.filter_map do |product_id, quantity|
      product = products[product_id]
      LineItem.new(product:, quantity:) if product
    end
  end

  def count
    @items.values.sum
  end

  def subtotal_cents
    line_items.sum(&:subtotal_cents)
  end

  def total_cents
    subtotal_cents
  end

  def empty?
    count.zero?
  end

  def to_h
    @items
  end
end
