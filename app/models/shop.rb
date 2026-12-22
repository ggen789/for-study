class Shop < ApplicationRecord
  belongs_to :category
  has_many :news_articles, dependent: :destroy
  has_many :reviews, dependent: :destroy

  validates :name, presence: true
  validates :area, presence: true
  validates :rating, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 5 }

  before_save :normalize_name

  scope :popular, -> { where("review_count >= ?", 100).order(rating: :desc, review_count: :desc) }
  scope :in_area, ->(area) { where(area: area) if area.present? }

  def self.ranking(limit: 10)
    popular.limit(limit)
  end

  def popular?
    review_count >= 100 && rating >= 4.0
  end

  def display_name
    "#{name}（#{area}）"
  end

  def latest_news_title
    news_articles.published.order(published_at: :desc).first&.title
  end

  private

  def normalize_name
    self.name = name.to_s.strip
  end
end
