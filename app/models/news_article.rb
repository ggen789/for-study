class NewsArticle < ApplicationRecord
  belongs_to :shop
  has_many :deliveries, dependent: :destroy
  has_many :subscribers, through: :deliveries

  enum :status, { draft: 0, published: 1 }

  validates :title, presence: true, length: { maximum: 100 }
  validates :body, presence: true

  before_save :set_slug

  scope :recent, -> { order(created_at: :desc) }

  def publish!
    transaction do
      update!(status: :published, published_at: Time.current)

      Subscriber.active.find_each do |subscriber|
        deliveries.create!(subscriber: subscriber)
      end
    end

    DeliverNewsJob.perform_later(id)
  end

  def summary(length: 60)
    body.to_s.truncate(length)
  end

  private

  def set_slug
    self.slug = title.to_s.parameterize.presence || "article-#{id || 'new'}"
  end
end
