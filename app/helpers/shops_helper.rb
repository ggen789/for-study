module ShopsHelper
  def popularity_label(shop)
    return "人気店" if shop.popular?
    return "注目" if shop.review_count >= 50

    "新規"
  end

  def rating_stars(shop)
    full = shop.rating.round
    "★" * full + "☆" * (5 - full)
  end
end
