class LanguageModelMessagesService
  DEFAULT_TEMPERATURE = 0.1

  def initialize(messages:, language_model_name:, temperature: DEFAULT_TEMPERATURE)
    @messages = messages[0..-2]
    @last_message_content = messages.last&.content
    @language_model_name = language_model_name
    @temperature = temperature
  end

  def call
    response = make_openrouter_request
    content = response.content

    if content.blank?
      error("No content returned from language model")
    else
      { success: true, content: }
    end

  rescue StandardError => e
    Rails.logger.error "LanguageModelMessagesService error: #{e.message}"
    error(e.message)
  end

  private

  attr_reader :messages, :language_model_name, :temperature, :last_message_content

  def error(message)
    {
      success: false,
      content: message
    }
  end

  def make_openrouter_request
    chat = RubyLLM.chat(
      provider: :openrouter,
      model: language_model_name,
      assume_model_exists: true,
    )

    messages.each { |message| chat.add_message(message) }

    chat.ask(last_message_content)
  end

  def openrouter_api_key
    Rails.application.credentials.openrouter_api_key || ENV['OPENROUTER_API_KEY']
  end
end
