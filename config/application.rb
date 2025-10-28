require_relative "boot"
require "rails/all"

Bundler.require(*Rails.groups)

module Mediaproject
  class Application < Rails::Application
    config.load_defaults 8.0
    config.autoload_lib(ignore: %w[assets tasks])

    # 🔧 Настраиваем Propshaft, чтобы он знал, где искать ассеты
    config.assets.paths << Rails.root.join("app", "assets", "images")
    config.assets.paths << Rails.root.join("app", "assets", "fonts")
    config.assets.paths << Rails.root.join("app", "assets", "stylesheets")
  end
end
