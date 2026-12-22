class NewsArticlesController < ApplicationController
  before_action :set_news_article, only: %i[show publish]

  def index
    @news_articles = NewsArticle.published.includes(:shop).order(published_at: :desc)
  end

  def show
  end

  def new
    @news_article = NewsArticle.new
    @shops = Shop.order(:name)
  end

  def create
    @news_article = NewsArticle.new(news_article_params)

    if @news_article.save
      redirect_to @news_article, notice: "ニュース記事を作成しました。"
    else
      @shops = Shop.order(:name)
      render :new, status: :unprocessable_entity
    end
  end

  def publish
    NewsPublisher.new(@news_article).call
    redirect_to @news_article, notice: "公開して配信を予約しました。"
  rescue NewsPublisher::AlreadyPublished
    redirect_to @news_article, alert: "すでに公開済みです。"
  end

  private

  def set_news_article
    @news_article = NewsArticle.find(params[:id])
  end

  def news_article_params
    params.require(:news_article).permit(:title, :body, :shop_id)
  end
end
