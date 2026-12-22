require_relative "boot"

require "rails/all"

Bundler.require(*Rails.groups)

module ShopNews
  class Application < Rails::Application
    config.load_defaults 7.1
    config.time_zone = "Tokyo"
    config.i18n.default_locale = :ja
    config.active_job.queue_adapter = :async
  end
end
