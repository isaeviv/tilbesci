module Building
  class BuildBatchService

    attr_reader :batch, :target_locale, :target_format

    def initialize batch, target_locale, target_format: :json
      @batch = batch
      @target_locale = target_locale
      @target_format = target_format
    end

    def call
      @batch.source_file.find_each do |source_file|
        BuildSourceFileService.new(source_file, target_locale, target_format: target_format).call
      end
    end
  end
end
