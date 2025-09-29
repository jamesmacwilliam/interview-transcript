class TranscriptConversationJob < ApplicationJob
  queue_as :default

  def perform(conversation_id)
    conversation = Conversation.find_by(id: conversation_id)
    return unless conversation

    messages = ConversationMessagesBuilder.new(conversation).build
    language_model_name = conversation.language_model.openrouter_name
    language_model_messages_service = LanguageModelMessagesService.new(messages:, language_model_name:)
    response = language_model_messages_service.call
    if response[:success]
      conversation.conversation_messages.create(role: :assistant, content: response[:content])
    end

    Turbo::StreamsChannel.broadcast_refresh_to([conversation, :messages])
  end
end
