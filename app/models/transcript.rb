class Transcript < ApplicationRecord
  belongs_to :user

  has_many :conversations, dependent: :destroy

  validates :content, presence: true
  validates :nickname, presence: true

  before_validation :set_nickname

  private

  def set_nickname
    self.nickname = content.truncate(20) if nickname.blank?
  end
end
