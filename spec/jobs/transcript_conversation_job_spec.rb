require 'rails_helper'

RSpec.describe TranscriptConversationJob, type: :job do
  let(:user) { create(:user) }
  let(:transcript) { create(:transcript, user: user, content: "This is a test transcript about AI and machine learning.") }
  let(:language_model) { create(:language_model, openrouter_name: 'openai/gpt-4o') }
  let(:conversation) { create(:conversation, transcript: transcript, language_model: language_model) }
  let(:job) { described_class.new }

  describe '#perform' do
    let(:mock_messages) do
      [
        RubyLLM::Message.new(role: :system, content: 'You are a helpful assistant.'),
        RubyLLM::Message.new(role: :user, content: 'What was discussed in the transcript?')
      ]
    end
    let(:mock_builder) { instance_double(ConversationMessagesBuilder) }
    let(:mock_service) { instance_double(LanguageModelMessagesService) }

    before do
      allow(ConversationMessagesBuilder).to receive(:new).with(conversation).and_return(mock_builder)
      allow(mock_builder).to receive(:build).and_return(mock_messages)
      allow(LanguageModelMessagesService).to receive(:new).and_return(mock_service)
    end

    context 'when the service call is successful' do
      let(:successful_response) { { success: true, content: 'The transcript discusses AI and machine learning topics.' } }

      before do
        allow(mock_service).to receive(:call).and_return(successful_response)
      end

      it 'creates a new assistant message and broadcasts a refresh to the conversation messages stream' do
        expect(Turbo::StreamsChannel).to receive(:broadcast_refresh_to).with(conversation, :messages)

        expect { job.perform(conversation.id) }.to change(conversation.conversation_messages, :count).by(1)
      end
    end

    context 'when the service call fails' do
      let(:failed_response) { { success: false, content: 'API Error occurred' } }

      before do
        allow(mock_service).to receive(:call).and_return(failed_response)
      end

      it 'does not create a new assistant message and broadcasts a refresh to the conversation messages stream' do
        expect(Turbo::StreamsChannel).to receive(:broadcast_refresh_to).with(conversation, :messages)
        expect(conversation.conversation_messages).not_to receive(:create)

        job.perform(conversation.id)
      end
    end

    context 'when conversation is not found' do
      it 'does not create a new assistant message and broadcasts a refresh to the conversation messages stream' do
        expect(Turbo::StreamsChannel).not_to receive(:broadcast_refresh_to)
        expect(conversation.conversation_messages).not_to receive(:create)

        job.perform(999)
      end
    end
  end
end
