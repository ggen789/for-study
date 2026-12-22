class PagesController < ApplicationController
  def about
    @shop_count = Shop.count
    @subscriber_count = Subscriber.active.count
  end
end
