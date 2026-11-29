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
class SourceFile < ApplicationRecord
  extend Enumerize

  belongs_to :game
  has_many :translation_keys, dependent: :nullify

  enumerize :status, in: { pending: 0, processing: 1, processed: 2, failed: 3 }, default: :pending, scope: true

  mount_uploader :file, FileUploader
  mount_uploader :exported_file, FileUploader

  validates :file, presence: true
  validates :relative_path, uniqueness: { scope: :game_id }
end
