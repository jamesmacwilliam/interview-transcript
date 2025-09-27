class LanguageModel < ApplicationRecord
  validates :openrouter_name, presence: true, uniqueness: true
  validates :title, presence: true
end
