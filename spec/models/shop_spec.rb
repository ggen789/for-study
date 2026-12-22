require "rails_helper"

RSpec.describe Shop, type: :model do
  describe ".popular" do
    it "レビュー数が100件以上のお店だけを返す" do
      category = Category.create!(name: "ラーメン")
      popular = Shop.create!(name: "人気店", area: "難波", rating: 4.5,
                             review_count: 150, category: category)
      Shop.create!(name: "無名店", area: "難波", rating: 4.9,
                   review_count: 10, category: category)

      expect(Shop.popular).to contain_exactly(popular)
    end
  end

  describe "#popular?" do
    it "レビュー数と評価の両方を満たすと true になる" do
      shop = Shop.new(review_count: 100, rating: 4.0)

      expect(shop.popular?).to be(true)
    end
  end
end
