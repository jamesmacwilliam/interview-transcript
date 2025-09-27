require 'rails_helper'

RSpec.describe Conversation, type: :model do
  subject { build(:conversation) }

  it { is_expected.to belong_to(:transcript) }
  it { is_expected.to belong_to(:language_model) }
  it { is_expected.to have_many(:conversation_messages).dependent(:destroy) }

  it { is_expected.to validate_presence_of(:nickname) }
  it { is_expected.to validate_uniqueness_of(:nickname).scoped_to(:transcript_id) }
end
