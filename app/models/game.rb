# == Schema Information
#
# Table name: games
# Database name: primary
#
#  id              :bigint           not null, primary key
#  fallback_chains :jsonb            not null
#  name            :string
#  source_locale   :string           default("ru"), not null
#  created_at      :datetime         not null
#  updated_at      :datetime         not null
#
class Game < ApplicationRecord
  has_many :source_files, dependent: :destroy
  has_many :exports, dependent: :destroy

  has_many :translation_keys, through: :source_files
  has_many :translations, through: :translation_keys

  validates :name, presence: true, uniqueness: true

  accepts_nested_attributes_for :source_files, allow_destroy: true, reject_if: :all_blank

  def self.ransackable_attributes(auth_object = nil)
    ["name"]
  end
end
