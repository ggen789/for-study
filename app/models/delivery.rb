class Delivery < ApplicationRecord
  belongs_to :news_article
  belongs_to :subscriber

  scope :unsent, -> { where(sent_at: nil) }

  def mark_as_sent!
    update!(sent_at: Time.current)
  end

  def sent?
    sent_at.present?
  end
end
