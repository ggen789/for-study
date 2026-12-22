require "rails_helper"

RSpec.describe "Shops", type: :request do
  describe "GET /shops" do
    it "人気店一覧を表示する" do
      category = Category.create!(name: "カフェ")
      Shop.create!(name: "伏見珈琲", area: "伏見", rating: 4.4,
                   review_count: 180, category: category)

      get shops_path

      expect(response).to have_http_status(:ok)
      expect(response.body).to include("伏見珈琲")
    end
  end
end
