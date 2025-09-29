require 'rails_helper'

RSpec.describe ConversationMessagesBuilder do
  let(:user) { create(:user) }
  let(:transcript) { create(:transcript, user: user, content: "This is a test transcript about AI and machine learning.") }
  let(:language_model) { create(:language_model) }
  let(:conversation) { create(:conversation, transcript:, language_model:) }
  let(:builder) { described_class.new(conversation) }

  describe '#build' do
    context 'with no conversation messages' do
      it 'returns only the system message' do
        messages = builder.build

        expect(messages.size).to eq(1)
        expect(messages.first.role).to eq(:system)

        system_content = messages.first.content

        expect(system_content).to include('You are an AI assistant helping to answer questions about a transcript.')
        expect(system_content).to include(transcript.content)
        expect(system_content).to include('Keep your answers focused on this transcript content')
        expect(system_content).to include('Do not create unrelated content like code, scripts')
      end
    end

    context 'with conversation messages' do
      before do
        create(:conversation_message, conversation: conversation, role: 'user', content: 'What was discussed?')
        create(:conversation_message, conversation: conversation, role: 'assistant', content: 'The transcript discusses AI topics.')
      end

      it 'returns system message followed by conversation messages' do
        messages = builder.build

        expect(messages.size).to eq(3)
        
        # System message
        expect(messages[0].role).to eq(:system)
        expect(messages[0].content).to include(transcript.content)
        
        # User message
        expect(messages[1].role).to eq(:user)
        expect(messages[1].content).to eq('What was discussed?')
        
        # Assistant message
        expect(messages[2].role).to eq(:assistant)
        expect(messages[2].content).to eq('The transcript discusses AI topics.')
      end
    end
  end
end
