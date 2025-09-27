class ConversationMessage < ApplicationRecord
  VALID_ROLES = ["user", "assistant"].freeze

  belongs_to :conversation

  validates :content, presence: true
  validates :role, presence: true
  validates :role, inclusion: { in: VALID_ROLES }
end
