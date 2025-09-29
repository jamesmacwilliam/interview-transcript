class ConversationMessagesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_conversation
  before_action :set_transcript

  def create
    @new_message = @conversation.conversation_messages.build(message_params)
    
    if @new_message.save
      # Queue the job to get AI response
      TranscriptConversationJob.perform_later(@conversation.id)
      
      respond_to do |format|
        format.turbo_stream
      end
    else
      respond_to do |format|
        format.turbo_stream { render turbo_stream: turbo_stream.replace("message_form", partial: "conversation_messages/form", locals: { conversation: @conversation, new_message: @new_message }) }
      end
    end
  end

  private

  def set_conversation
    @conversation = current_user.transcripts.find(params[:transcript_id]).conversations.find(params[:conversation_id])
  end

  def set_transcript
    @transcript = @conversation.transcript
  end

  def message_params
    params.require(:conversation_message).permit(:content, :role)
  end
end
