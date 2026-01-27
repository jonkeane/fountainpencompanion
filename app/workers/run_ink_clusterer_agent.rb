class RunInkClustererAgent
  include Sidekiq::Worker

  sidekiq_options queue: "agents-ink-clusterer"

  def perform(klass, *)
    return unless Rails.application.config.openai_enabled

    klass.constantize.new(*).perform
  end
end
