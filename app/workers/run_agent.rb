class RunAgent
  include Sidekiq::Worker
  include Sidekiq::Throttled::Worker

  sidekiq_throttle concurrency: { limit: 2 }
  sidekiq_options queue: "agents"

  def perform(klass, *)
    return unless Rails.application.config.openai_enabled

    klass.constantize.new(*).perform
  end
end
