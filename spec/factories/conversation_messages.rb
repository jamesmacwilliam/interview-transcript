FactoryBot.define do
  factory :conversation_message do
    conversation
    content { Faker::Lorem.paragraph }
    role { ConversationMessage::VALID_ROLES.sample }
    metadata { {} }
  end
end
