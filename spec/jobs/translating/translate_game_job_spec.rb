require 'rails_helper'

RSpec.describe Translating::TranslateGameJob, type: :job do
  let(:game) { create(:game) }
  let(:source_file) { create(:source_file, game: game) }
  let!(:translation_key1) { create(:translation_key, game: game, source_file: source_file) }
  let!(:translation_key2) { create(:translation_key, game: game, source_file: source_file) }
  
  describe '#perform' do
    it 'enqueues TranslateKeyJob for each translation key' do
      expect {
        described_class.perform_now(game.id, :en, :kjh)
      }.to have_enqueued_job(Translating::TranslateKeyJob).exactly(2).times
    end
  end
end
