class TranscriptsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_transcript, only: [:show]

  def index
    @transcripts = current_user.transcripts
    
    if params[:search].present?
      search_term = params[:search].downcase
      @transcripts = @transcripts.where(
        "LOWER(nickname) LIKE ? OR LOWER(content) LIKE ?", 
        "%#{search_term}%", 
        "%#{search_term}%"
      )
    end
    
    @transcripts = @transcripts.order(created_at: :desc)
  end

  def show
    @conversations = @transcript.conversations.order(created_at: :desc)
  end

  def new
    @transcript = current_user.transcripts.build
  end

  def create
    @transcript = current_user.transcripts.build(transcript_params)
    
    if @transcript.save
      redirect_to @transcript, notice: 'Transcript was successfully created.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def set_transcript
    @transcript = current_user.transcripts.find(params[:id])
  end

  def transcript_params
    params.require(:transcript).permit(:content, :nickname)
  end
end
