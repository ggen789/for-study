class Category < ApplicationRecord
  has_many :shops, dependent: :restrict_with_error

  validates :name, presence: true, uniqueness: true

  def shop_names
    shops.order(:name).map(&:name)
  end
end
