require 'rails_helper'

RSpec.describe Transcript, type: :model do
  subject { build(:transcript) }

  it { is_expected.to belong_to(:user) }
  it { is_expected.to have_many(:conversations).dependent(:destroy) }

  it { is_expected.to validate_presence_of(:content) }

  describe "before_validation :set_nickname" do
    it "sets the nickname to the first 20 characters of the content" do
      transcript = create(:transcript, content: "Hello, world!", nickname: nil)
      expect(transcript.nickname).to eq("Hello, world!")
    end

    it "does not set the nickname if it is already set" do
      transcript = create(:transcript, content: "Hello, world!", nickname: "my nickname")
      expect(transcript.nickname).to eq("my nickname")
    end
  end
end
