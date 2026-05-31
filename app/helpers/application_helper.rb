module ApplicationHelper
  def format_price(cents)
    number_to_currency(cents / 100.0)
  end

  def inventory_badge(product)
    if product.in_stock?
      tag.span "#{product.inventory_count} in stock",
        class: "rounded-full bg-emerald-50 px-3 py-1 text-xs font-semibold text-emerald-700 ring-1 ring-emerald-600/10"
    else
      tag.span "Sold out",
        class: "rounded-full bg-stone-100 px-3 py-1 text-xs font-semibold text-stone-500 ring-1 ring-stone-900/5"
    end
  end
end
