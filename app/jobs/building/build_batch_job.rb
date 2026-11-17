module Building
  class BuildBatchJob
    queue_as :default

    def perform batch_id, target_locale
      @batch = Batch.find(batch_id)
      BuildBatchService.new(@batch, target_locale)
    end
  end
end
