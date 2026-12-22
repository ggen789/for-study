class ShopsController < ApplicationController
  before_action :set_shop, only: %i[show]

  def index
    @shops = Shop.popular.includes(:category).limit(20)
    @areas = @shops.map(&:area).uniq.sort
  end

  def show
    @news_articles = @shop.news_articles.published.order(published_at: :desc)
    @recent_reviews = @shop.reviews.order(created_at: :desc).limit(5)
  end

  private

  def set_shop
    @shop = Shop.find(params[:id])
  end
end
