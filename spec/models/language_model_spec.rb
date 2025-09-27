require 'rails_helper'

RSpec.describe LanguageModel, type: :model do
  subject { build(:language_model) }

  it { is_expected.to validate_presence_of(:openrouter_name) }
  it { is_expected.to validate_presence_of(:title) }
  it { is_expected.to validate_uniqueness_of(:openrouter_name) }
end
