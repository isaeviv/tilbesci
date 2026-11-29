require 'rails_helper'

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
RSpec.describe SourceFile, type: :model do
  pending "add some examples to (or delete) #{__FILE__}"
end
