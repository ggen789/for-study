class Review < ApplicationRecord
  belongs_to :shop

  validates :score, inclusion: { in: 1..5 }

  after_save :refresh_shop_rating

  private

  def refresh_shop_rating
    average = shop.reviews.average(:score)
    shop.update!(rating: average || 0, review_count: shop.reviews.count)
  end
end
