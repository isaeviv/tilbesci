# == Schema Information
#
# Table name: source_files
# Database name: primary
#
#  id            :bigint           not null, primary key
#  exported_file :string
#  file          :string
#  relative_path :string
#  status        :integer          default("pending"), not null
#  created_at    :datetime         not null
#  updated_at    :datetime         not null
#  game_id       :bigint           not null
#
# Indexes
#
#  index_source_files_on_game_id  (game_id)
#
# Foreign Keys
#
#  fk_rails_...  (game_id => games.id)
#
FactoryBot.define do
  factory :source_file do
    association :game
    file { Rack::Test::UploadedFile.new(Rails.root.join('spec', 'fixtures', 'files', 'test.json'), 'application/json') }
    status { :pending }
  end
end
