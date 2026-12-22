class NewsPublisher
  class AlreadyPublished < StandardError; end

  def initialize(news_article)
    @news_article = news_article
  end

  def call
    raise AlreadyPublished if @news_article.published?

    @news_article.publish!
  end
end
