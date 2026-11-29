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
FactoryBot.define do
  factory :game do
    name { Faker::Games.name }
  end
end
