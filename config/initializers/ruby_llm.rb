RubyLLM.configure do |config|
  config.openrouter_api_key = ENV['OPENROUTER_API_KEY'] || Rails.application.credentials.dig(:openrouter_api_key)
  # Use the new association-based acts_as API (recommended)
  #config.use_new_acts_as = true
end
