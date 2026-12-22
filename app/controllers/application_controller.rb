class ApplicationController < ActionController::Base
  before_action :set_locale
  before_action :set_unread_news_count

  rescue_from ActiveRecord::RecordNotFound, with: :render_not_found

  private

  def set_locale
    I18n.locale = params[:locale]&.to_sym || I18n.default_locale
  end

  def set_unread_news_count
    @unread_news_count = NewsArticle.published.where("published_at > ?", 1.week.ago).count
  end

  def render_not_found
    render file: Rails.public_path.join("404.html"), status: :not_found, layout: false
  end
end
