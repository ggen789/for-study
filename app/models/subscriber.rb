class Subscriber < ApplicationRecord
  has_many :deliveries, dependent: :destroy
  has_many :news_articles, through: :deliveries

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true,
                    format: { with: URI::MailTo::EMAIL_REGEXP }

  before_save :normalize_email

  scope :active, -> { where(active: true) }

  def unsubscribe!
    update!(active: false)
  end

  private

  def normalize_email
    self.email = email.to_s.strip.downcase
  end
end
