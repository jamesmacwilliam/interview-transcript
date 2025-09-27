require 'rails_helper'

RSpec.describe ConversationMessage, type: :model do
  it { is_expected.to belong_to(:conversation) }
  it { is_expected.to validate_presence_of(:content) }
  it { is_expected.to validate_presence_of(:role) }
  it { is_expected.to validate_inclusion_of(:role).in_array(ConversationMessage::VALID_ROLES) }
end
