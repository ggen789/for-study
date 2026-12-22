class DeliverNewsJob < ApplicationJob
  queue_as :default

  def perform(news_article_id)
    article = NewsArticle.find(news_article_id)

    article.deliveries.unsent.includes(:subscriber).find_each do |delivery|
      next unless delivery.subscriber.active?

      NewsMailer.notify(delivery).deliver_now
      delivery.mark_as_sent!
    end
  end
end
