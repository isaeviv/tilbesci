module Parsing
  class HandleJsonService < BaseService

    attr_reader :source_file, :file_path, :locale, :game, :file_keys

    def initialize(source_file)
      @source_file = source_file
      @file_path = source_file.file.path
      @game = source_file.game
      @locale = @game.source_locale
      @file_keys = []
    end

    def call
      log_event "#call", ""
      source_file.update!(status: :processing)
      parse_json

      # помечаю все ключи которые исчезли из файлов как устаревшие
      source_file.translation_keys.where.not(name: file_keys).update_all outdated: true

      source_file.update!(status: :processed)
    rescue => e
      source_file.update!(status: :failed)
      Rails.logger.error("!!! JSON parsing error for file: '#{source_file.file.identifier}'. error: '#{e.message}' !!!")
      raise
    end

    def save_translations(key_name:, value:)
      translation_key = source_file.translation_keys.find_or_create_by!(name: key_name, game: game)
      translation = translation_key.translations.find_or_initialize_by(locale: locale)
      translation.value = value
      translation.save!
      log_event "save_translation", {locale: locale, key: translation_key.name, value: value}
    rescue => e
      Rails.logger.error("!!! JSON parsing error for key: '#{key_name}'. value: '#{value}'. error: '#{e.message}' !!!")
    end

    private

    def parse_json
      File.open(file_path, 'r') do |file|
        parser << file.read
      end
    end

    def parser
      service_instance = self
      JSON::Stream::Parser.new do
        key do |k|
          @current_key = k
          service_instance.file_keys << k
        end
        value do |v|
          service_instance.save_translations(key_name: @current_key, value: v)
        end
      end
    end
  end
end
