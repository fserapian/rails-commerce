class Product < ApplicationRecord
  validates :name, :short_description, :description, :image_url, presence: true
  validates :price_cents, numericality: { greater_than_or_equal_to: 0, only_integer: true }
  validates :inventory_count, numericality: { greater_than_or_equal_to: 0, only_integer: true }

  scope :available_first, -> { order(Arel.sql("inventory_count > 0 DESC"), :name) }

  def price
    price_cents / 100.0
  end

  def in_stock?
    inventory_count.positive?
  end
end
