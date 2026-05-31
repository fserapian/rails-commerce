products = [
  {
    name: "Merino Everyday Tee",
    short_description: "A refined base layer in breathable merino jersey.",
    description: "Cut from soft, temperature-regulating merino jersey, this everyday tee keeps its shape through weekday layering and weekend travel. The fit is relaxed without feeling oversized.",
    price_cents: 5800,
    inventory_count: 18,
    image_url: "https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?auto=format&fit=crop&w=1000&q=80"
  },
  {
    name: "Washed Canvas Overshirt",
    short_description: "Midweight canvas overshirt with utility pockets.",
    description: "A sturdy overshirt made for transitional weather. Garment-washed cotton canvas gives it a broken-in hand, while two chest pockets keep the look clean and practical.",
    price_cents: 12800,
    inventory_count: 11,
    image_url: "https://images.unsplash.com/photo-1591047139829-d91aecb6caea?auto=format&fit=crop&w=1000&q=80"
  },
  {
    name: "Tailored Stretch Chino",
    short_description: "Slim tailored chinos with all-day comfort.",
    description: "These chinos pair a sharp tapered profile with a touch of stretch for movement. Dress them up with a knit polo or keep them casual with sneakers and a tee.",
    price_cents: 9800,
    inventory_count: 24,
    image_url: "https://images.unsplash.com/photo-1473966968600-fa801b869a1a?auto=format&fit=crop&w=1000&q=80"
  },
  {
    name: "Ribbed Knit Polo",
    short_description: "Textured knit polo with a soft open collar.",
    description: "A premium knit polo with subtle rib texture and a clean open collar. It has enough polish for dinner and enough ease for everyday wear.",
    price_cents: 8400,
    inventory_count: 15,
    image_url: "https://images.unsplash.com/photo-1618354691373-d851c5c3a990?auto=format&fit=crop&w=1000&q=80"
  },
  {
    name: "Compact Travel Hoodie",
    short_description: "Lightweight hoodie designed for layering.",
    description: "A compact French terry hoodie with a smooth face and soft interior. It packs easily, layers neatly, and works year-round.",
    price_cents: 9200,
    inventory_count: 9,
    image_url: "https://images.unsplash.com/photo-1556821840-3a63f95609a7?auto=format&fit=crop&w=1000&q=80"
  },
  {
    name: "Pleated Wide-Leg Trouser",
    short_description: "Fluid wide-leg trouser with crisp pleats.",
    description: "Elegant, easy trousers with a high rise, soft drape, and front pleats. The silhouette feels modern while staying comfortable from morning to evening.",
    price_cents: 11800,
    inventory_count: 7,
    image_url: "https://images.unsplash.com/photo-1594633312681-425c7b97ccd1?auto=format&fit=crop&w=1000&q=80"
  },
  {
    name: "Quilted Liner Jacket",
    short_description: "Light insulation with a clean collarless shape.",
    description: "This quilted liner adds warmth without bulk. Wear it under a coat on cold days or over a sweatshirt when the forecast is mild.",
    price_cents: 14800,
    inventory_count: 5,
    image_url: "https://images.unsplash.com/photo-1543076447-215ad9ba6923?auto=format&fit=crop&w=1000&q=80"
  },
  {
    name: "Organic Cotton Crew Sock Set",
    short_description: "Three pairs of soft ribbed crew socks.",
    description: "A drawer essential upgraded in organic cotton with a cushioned sole and stay-put rib. Comes as a tonal three-pack for easy pairing.",
    price_cents: 3200,
    inventory_count: 0,
    image_url: "https://images.unsplash.com/photo-1586350977771-b3b0abd50c82?auto=format&fit=crop&w=1000&q=80"
  }
]

products.each do |attributes|
  Product.find_or_initialize_by(name: attributes[:name]).tap do |product|
    product.update!(attributes)
  end
end
