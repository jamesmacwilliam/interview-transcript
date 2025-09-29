class Conversation < ApplicationRecord
  belongs_to :transcript
  belongs_to :language_model

  has_many :conversation_messages, dependent: :destroy

  validates :nickname, presence: true
  validates :nickname, uniqueness: { scope: :transcript_id }
  validates :language_model_id, presence: true
end
