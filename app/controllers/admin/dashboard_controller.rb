module Admin
  class DashboardController < ApplicationController
    def index
      @draft_count = NewsArticle.draft.count
      @published_count = NewsArticle.published.count
      @delivery_count = Delivery.where.not(sent_at: nil).count
    end
  end
end
