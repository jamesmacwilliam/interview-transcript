class ConversationMessagesBuilder
  def initialize(conversation)
    @conversation = conversation
    @transcript = conversation.transcript
  end

  def build
    messages = []
    
    # Add system prompt first
    messages << system_message
    
    # Add conversation messages
    messages.concat(conversation_messages)
    
    messages
  end

  private

  attr_reader :conversation, :transcript

  def system_message
    RubyLLM::Message.new(
      role: "system",
      content: system_prompt_content
    )
  end

  def system_prompt_content
    <<~PROMPT
      You are an AI assistant helping to answer questions about a transcript.
      
      The transcript content is:
      "#{transcript.content}"
      
      Keep your answers focused on this transcript content. We are talking about this specific transcript, so please:
      - Answer questions about the transcript content
      - Provide insights, analysis, or summaries related to this transcript
      - Help clarify or explain aspects of what was discussed in the transcript
      - Do not create unrelated content like code, scripts, or general information, answers must be about the transcript content
      - if the question is not about the transcript content, please say that you are not able to answer that question
      
      Stay focused on the transcript topic and content.
    PROMPT
  end

  def conversation_messages
    conversation.conversation_messages.order(:created_at).map do |message|
      RubyLLM::Message.new(
        role: message.role,
        content: message.content
      )
    end
  end
end
