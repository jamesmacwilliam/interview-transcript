class Layout::WithSidebarComponent < ViewComponent::Base
  renders_one :sidebar
  renders_one :main_content

  def initialize(title:, subtitle: nil, actions: nil)
    @title = title
    @subtitle = subtitle
    @actions = actions
  end

  private

  attr_reader :title, :subtitle, :actions
end
