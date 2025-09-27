FactoryBot.define do
  factory :conversation do
    transcript
    language_model
    websearch { false }
    nickname {|n| "Conversation #{n}"}
  end
end
