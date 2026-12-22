class NewsMailer < ApplicationMailer
  def notify(delivery)
    @delivery = delivery
    @news_article = delivery.news_article
    @shop = @news_article.shop
    @subscriber = delivery.subscriber

    mail(
      to: @subscriber.email,
      subject: "【人気店ニュース】#{@news_article.title}"
    )
  end
end
