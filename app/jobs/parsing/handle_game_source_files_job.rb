module Parsing
  class HandleGameSourceFilesJob < ApplicationJob
    queue_as :default

    def perform(game_id)
      @game = Game.find(game_id)

      @game.source_files.where(status: [:pending, :failed]).find_each do |source_file|
        Parsing::HandleJsonService.new(source_file).call
      end
    end
  end
end
