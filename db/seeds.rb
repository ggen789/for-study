ramen = Category.create!(name: "ラーメン")
cafe = Category.create!(name: "カフェ")

Shop.create!(
  name: "麺屋パチーノ",
  area: "難波",
  description: "行列のできる濃厚ラーメン。",
  rating: 4.6,
  review_count: 320,
  category: ramen
)

Shop.create!(
  name: "伏見珈琲",
  area: "伏見",
  description: "静かに読書できるカフェ。",
  rating: 4.4,
  review_count: 180,
  category: cafe
)

Subscriber.create!(name: "nisida", email: "nisida@example.com")
Subscriber.create!(name: "休止中さん", email: "paused@example.com", active: false)
