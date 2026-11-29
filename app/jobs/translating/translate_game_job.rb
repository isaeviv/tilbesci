module Translating
  class TranslateGameJob < ApplicationJob
    queue_as :default

    def perform(game_id, source_locale, target_locale)
      game = Game.find(game_id)

      game.source_files.find_each do |source_file|
        source_file.translation_keys.includes(:translations).find_each do |tk|
          # Чтобы лишний раз не дергать уже переведенные строки
          # Селект здесь чтобы избежать n + 1
          if tk.translations.select{|trans| trans.locale == target_locale }.blank?
            TranslateKeyJob.perform_later(tk.id, source_locale, target_locale)
          end
        end
      end
    end
  end
end
