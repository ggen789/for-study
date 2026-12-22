namespace :news do
  desc "未送信の配信を再送する"
  task resend_unsent: :environment do
    Delivery.unsent.find_each do |delivery|
      DeliverNewsJob.perform_later(delivery.news_article_id)
    end
  end
end
