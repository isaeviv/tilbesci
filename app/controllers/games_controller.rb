class GamesController < ApplicationController
  before_action :set_game, only: %i[ show edit translate parse update destroy ]

  def parse
    if @game.source_files.empty? || @game.source_files.any? { |sf| sf.file.blank? }
      redirect_to @game, alert: t(".alert")
    else
      job = Parsing::HandleGameSourceFilesJob.perform_later(@game.id)
      redirect_to @game, notice: t(".notice", job_id: job.job_id)
    end
  end

  def translate
    # if @game.state.in_progress? || @game.state.translated?
    #   redirect_to @game, alert: t(".alert")
    #   return
    # end

    target_locale = params[:target_locale]
    source_locale = params[:source_locale]
    
    job = Translating::TranslateGameJob.perform_later(@game.id, source_locale, target_locale)
    redirect_to @game, notice: t(".notice", job_id: job.job_id)
  end

  # GET /games or /games.json
  def index
    @pagy, @games = pagy(:offset, Game.all, limit: 20)
  end

  # GET /games/1 or /games/1.json
  def show
  end

  # GET /games/new
  def new
    @game = Game.new
  end

  # GET /games/1/edit
  def edit
  end

  # POST /games or /games.json
  def create
    @game = Game.new(game_params)

    respond_to do |format|
      if @game.save
        Parsing::HandleGameSourceFilesJob.perform_later(@game.id)
        format.html { redirect_to @game, notice: t(".notice") }
        format.json { render :show, status: :created, location: @game }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @game.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /games/1 or /games/1.json
  def update
    respond_to do |format|
      if @game.update(game_params)
        Parsing::HandleGameSourceFilesJob.perform_later(@game.id)
        format.html { redirect_to @game, notice: t(".notice"), status: :see_other }
        format.json { render :show, status: :ok, location: @game }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @game.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /games/1 or /games/1.json
  def destroy
    @game.destroy!

    respond_to do |format|
      format.html { redirect_to games_path, notice: t(".notice"), status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_game
      @game = Game.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def game_params
      params.expect(game: [ :name ], source_files_attributes: [ :id, :file, :relative_path,  :_destroy ])
    end
end
