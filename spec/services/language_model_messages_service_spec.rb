require 'rails_helper'

RSpec.describe LanguageModelMessagesService do
  let(:user) { create(:user) }
  let(:transcript) { create(:transcript, user: user) }
  let(:language_model) { create(:language_model, openrouter_name: 'openai/gpt-4o') }
  let(:messages) do
    [
      RubyLLM::Message.new(role: :system, content: 'You are a helpful assistant.' ),
      RubyLLM::Message.new(role: :user, content: 'Hello, how are you?' )
    ]
  end
  let(:service) { described_class.new(messages: messages, language_model_name: language_model.openrouter_name) }

  describe '#call' do
    context 'when API call is successful' do
      let(:mock_message) { instance_double(RubyLLM::Message, content: 'I am doing well, thank you for asking!') }
      let(:mock_chat) { instance_double(RubyLLM::Chat) }

      before do
        allow(RubyLLM).to receive(:chat).and_return(mock_chat)
        allow(mock_chat).to receive(:add_message)
        allow(mock_chat).to receive(:ask).and_return(mock_message)
      end

      it 'returns success with content' do
        result = service.call

        expect(result[:success]).to be true
        expect(result[:content]).to eq('I am doing well, thank you for asking!')
      end

      it 'calls RubyLLM with correct parameters' do
        expect(RubyLLM).to receive(:chat).with(
          provider: :openrouter,
          model: language_model.openrouter_name,
          assume_model_exists: true
        )

        expect(mock_chat).to receive(:add_message).with(messages.first)
        expect(mock_chat).to receive(:ask).with(messages.last.content)

        service.call
      end
    end

    context 'when custom temperature is provided' do
      let(:service_with_custom_temp) { described_class.new(messages: messages, language_model_name: language_model.openrouter_name, temperature: 0.7) }
      let(:mock_message) { instance_double(RubyLLM::Message, content: 'Response') }
      let(:mock_chat) { instance_double(RubyLLM::Chat) }

      before do
        allow(RubyLLM).to receive(:chat).and_return(mock_chat)
        allow(mock_chat).to receive(:add_message)
        allow(mock_chat).to receive(:ask).and_return(mock_message)
      end

      it 'uses the custom temperature' do
        expect(RubyLLM).to receive(:chat).with(
          provider: :openrouter,
          model: language_model.openrouter_name,
          assume_model_exists: true
        )

        service_with_custom_temp.call
      end
    end

    context 'when API call fails' do
      before do
        allow(RubyLLM).to receive(:chat).and_raise(StandardError.new('API Error'))
      end

      it 'returns failure with error message' do
        result = service.call

        expect(result[:success]).to be false
        expect(result[:content]).to eq('API Error')
      end

      it 'logs the error' do
        expect(Rails.logger).to receive(:error).with(/LanguageModelMessagesService error: API Error/)

        service.call
      end
    end

    context 'when response content is blank' do
      let(:mock_message) { instance_double(RubyLLM::Message, content: '') }
      let(:mock_chat) { instance_double(RubyLLM::Chat) }

      before do
        allow(RubyLLM).to receive(:chat).and_return(mock_chat)
        allow(mock_chat).to receive(:add_message)
        allow(mock_chat).to receive(:ask).and_return(mock_message)
      end

      it 'handles blank content gracefully' do
        result = service.call

        expect(result[:success]).to be false
        expect(result[:content]).to eq('No content returned from language model')
      end
    end
  end
end
