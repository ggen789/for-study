module ApplicationHelper
  def page_title(title = nil)
    title.present? ? "#{title} | 人気店ニュース" : "人気店ニュース"
  end

  def format_date(time)
    time&.strftime("%Y/%m/%d")
  end
end
