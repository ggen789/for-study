ActiveRecord::Schema[7.1].define(version: 2026_12_23_000001) do
  enable_extension "plpgsql"

  create_table "categories", force: :cascade do |t|
    t.string "name", null: false
    t.timestamps
  end

  create_table "shops", force: :cascade do |t|
    t.string "name", null: false
    t.string "area", null: false
    t.text "description"
    t.decimal "rating", precision: 3, scale: 2, default: "0.0", null: false
    t.integer "review_count", default: 0, null: false
    t.bigint "category_id", null: false
    t.timestamps
    t.index ["category_id"], name: "index_shops_on_category_id"
  end

  create_table "news_articles", force: :cascade do |t|
    t.string "title", null: false
    t.text "body", null: false
    t.string "slug"
    t.integer "status", default: 0, null: false
    t.datetime "published_at"
    t.bigint "shop_id", null: false
    t.timestamps
    t.index ["shop_id"], name: "index_news_articles_on_shop_id"
  end

  create_table "subscribers", force: :cascade do |t|
    t.string "name", null: false
    t.string "email", null: false
    t.boolean "active", default: true, null: false
    t.timestamps
    t.index ["email"], name: "index_subscribers_on_email", unique: true
  end

  create_table "deliveries", force: :cascade do |t|
    t.bigint "news_article_id", null: false
    t.bigint "subscriber_id", null: false
    t.datetime "sent_at"
    t.timestamps
    t.index ["news_article_id"], name: "index_deliveries_on_news_article_id"
    t.index ["subscriber_id"], name: "index_deliveries_on_subscriber_id"
  end

  create_table "reviews", force: :cascade do |t|
    t.bigint "shop_id", null: false
    t.integer "score", null: false
    t.text "comment"
    t.timestamps
    t.index ["shop_id"], name: "index_reviews_on_shop_id"
  end

  add_foreign_key "shops", "categories"
  add_foreign_key "news_articles", "shops"
  add_foreign_key "deliveries", "news_articles"
  add_foreign_key "deliveries", "subscribers"
  add_foreign_key "reviews", "shops"
end
