# Interview Transcript AI Assistant

A Rails application that allows users to upload interview transcripts and chat with AI models about their content. Built with modern web technologies including Turbo, Stimulus, and Tailwind CSS.

## Features

- **Transcript Management**: Upload, organize, and search through interview transcripts
- **AI Conversations**: Chat with various AI models (GPT-4o, Claude, Grok, etc.) about transcript content
- **Real-time Updates**: Seamless chat experience with Turbo Streams
- **Responsive Design**: Modern UI built with Tailwind CSS
- **Background Processing**: AI responses processed asynchronously with Solid Queue
- **User Authentication**: Secure user accounts with Devise

## Tech Stack

- **Backend**: Ruby on Rails 7
- **Frontend**: Turbo, Stimulus, Tailwind CSS
- **Database**: PostgreSQL
- **AI Integration**: OpenRouter API via RubyLLM gem
- **Background Jobs**: Solid Queue
- **Authentication**: Devise

## Prerequisites

- Ruby 3.1+
- Rails 7+
- PostgreSQL
- Node.js (for asset compilation)

## Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd interview-transcript
   ```

2. **Install dependencies**
   ```bash
   bundle install
   npm install
   ```

3. **Set up the database**
   ```bash
   rails db:create
   rails db:migrate
   rails db:seed
   ```

4. **Configure environment variables**
   
   Create a `.env` file or set up Rails credentials:
   ```bash
   rails credentials:edit
   ```
   
   Add your OpenRouter API key:
   ```yaml
   openrouter_api_key: your_api_key_here
   ```

5. **Start the application**
   ```bash
   bin/dev
   ```

   This will start:
   - Rails server (port 3000)
   - Tailwind CSS watcher
   - Solid Queue worker

## Usage

### Getting Started

1. **Sign up** for a new account or sign in
2. **Create a transcript** by clicking "Create New Transcript"
3. **Add your interview content** with a descriptive nickname
4. **Start a conversation** by selecting an AI model and asking questions
5. **Chat with AI** about your transcript content

### AI Models

The application supports multiple AI models via OpenRouter:
- GPT-4o
- Claude 3.5 Sonnet
- Grok Beta
- Kimi K2
- R1T2 Chimera

### Features Overview

- **Transcript Index**: Browse all your transcripts with search functionality
- **Conversation Management**: Create multiple conversations per transcript
- **Inline Editing**: Rename conversations with a simple click
- **Real-time Chat**: Messages appear instantly with AI responses
- **Responsive Design**: Works seamlessly on desktop and mobile

## Development

### Running Tests

```bash
bundle exec rspec
```

### Code Quality

```bash
bundle exec rubocop
```

### Database Tasks

```bash
# Reset database
rails db:reset

# Run migrations
rails db:migrate

# Seed data
rails db:seed
```

## Architecture

### Models

- **User**: Authentication and ownership
- **Transcript**: Interview content storage
- **Conversation**: AI chat sessions
- **ConversationMessage**: Individual messages
- **LanguageModel**: Available AI models

### Services

- **ConversationMessagesBuilder**: Constructs system prompts and message arrays
- **LanguageModelMessagesService**: Handles AI API calls via RubyLLM

### Background Jobs

- **TranscriptConversationJob**: Processes AI responses asynchronously

### Components

- **Layout::WithSidebarComponent**: Reusable sidebar layout for consistent UI

## API Integration

The application integrates with OpenRouter API to access various AI models. The integration is handled through the `RubyLLM` gem, providing a clean interface for AI interactions.

## Deployment

The application is containerized with Docker and can be deployed to any container platform. Ensure you have:

- PostgreSQL database
- Redis (for Solid Queue)
- OpenRouter API key configured

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests
5. Submit a pull request

## License

This project is licensed under the MIT License.