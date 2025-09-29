# Seed top 5 LanguageModels from OpenRouter
top_models = [
  {
    openrouter_name: "x-ai/grok-4-fast",
    title: "Grok 4"
  },
  {
    openrouter_name: "moonshot/moonshot-v1-128k",
    title: "Kimi K2"
  },
  {
    openrouter_name: "tng-tech-consulting/r1t2-chimera",
    title: "R1T2 Chimera"
  },
  {
    openrouter_name: "anthropic/claude-3.5-sonnet",
    title: "Claude 4 Sonnet"
  },
  {
    openrouter_name: "openai/gpt-4o",
    title: "GPT-4o"
  }
]

top_models.each do |model_data|
  LanguageModel.find_or_create_by!(openrouter_name: model_data[:openrouter_name]) do |lm|
    lm.title = model_data[:title]
  end
end
