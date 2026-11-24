module Building
  class BuildSourceFileService < BaseService

    attr_reader :source_file, :target_locale, :target_format, :formatter

    def initialize source_file, target_locale, target_format: :json
      @source_file = source_file
      @target_locale = target_locale
      @target_format = :json
      @formatter = FORMATTERS[target_format]
    end

    def call
      tempfile = Tempfile.new(["translations_export", ".#{@formatter.extension}"])

      tempfile.write(formatter.header)

      is_first = true

      source_file.translation_keys.in_batches(of: 500) do |batch|

        # TODO fallback локаль
        translations_by_key = Translation.where(
          translation_key_id: batch,
          locale: target_locale
        ).index_by(&:translation_key_id)

        batch.each do |key|
          value = translations_by_key[key.id]&.value || ""

          tempfile.write(formatter.separator) unless is_first
          tempfile.write(formatter.format_line(key.name, value))
          is_first = false
        end
      end

      tempfile.write(formatter.footer)

      tempfile.rewind

      exported_filename = source_file.file.file.original_filename rescue "out.#{formatter.extension}"
      source_file.exported_file.attach(io: tempfile, filename: exported_filename)

      yield(tempfile) if block_given?

      ensure
        tempfile.close
        tempfile.unlink
    end
  end
end
