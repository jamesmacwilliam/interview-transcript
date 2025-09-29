class ConversationsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_transcript, only: [:show, :new, :create, :update]
  before_action :set_conversation, only: [:show, :update]

  def show
    @conversation_messages = @conversation.conversation_messages.order(:created_at)
    @new_message = @conversation.conversation_messages.build(role: 'user')
  end

  def new
    @conversation = @transcript.conversations.build
  end

  def create
    @conversation = @transcript.conversations.build(conversation_params)
    initial_message = params[:conversation][:initial_message]
    
    # Set default nickname if not provided
    if @conversation.nickname.blank?
      @conversation.nickname = generate_conversation_name(initial_message)
    end
    
    if @conversation.save
      # Create the initial user message if provided
      if initial_message.present?
        @conversation.conversation_messages.create!(
          role: 'user',
          content: initial_message
        )
        
        # Queue the job to get AI response
        TranscriptConversationJob.perform_later(@conversation.id) if @conversation.conversation_messages.count.positive?
      end
      
      redirect_to transcript_conversation_path(@transcript, @conversation)
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @conversation.update(conversation_params)
      respond_to do |format|
        format.turbo_stream { render turbo_stream: turbo_stream.replace("conversations_list", partial: "conversations/sidebar", locals: { transcript: @transcript, current_conversation: @conversation }) }
        format.html { redirect_to transcript_conversation_path(@transcript, @conversation) }
      end
    else
      respond_to do |format|
        format.turbo_stream { render turbo_stream: turbo_stream.replace("conversations_list", partial: "conversations/sidebar", locals: { transcript: @transcript, current_conversation: @conversation }) }
        format.html { render :show, status: :unprocessable_entity }
      end
    end
  end

  private

  def set_conversation
    @conversation = current_user.transcripts.find(params[:transcript_id]).conversations.find(params[:id]) if params[:id]
  end

  def set_transcript
    @transcript = current_user.transcripts.find(params[:transcript_id])
  end

  def conversation_params
    params.require(:conversation).permit(:nickname, :language_model_id)
  end

  def default_nickname
    "Conversation #{@transcript.conversations.count + 1}"
  end

  def generate_conversation_name(message = nil)
    return default_nickname if message.blank?

    # Extract first few words and clean up
    words = message.strip.split(/\s+/).first(4)
    name = words.join(' ')
    
    # Truncate if too long and add ellipsis
    if name.length > 30
      name = name[0..26] + '...'
    end
    
    # Fallback if empty
    name.present? ? name : generate_default_nickname
  end
end
