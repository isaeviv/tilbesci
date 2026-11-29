class DetachFromBatch < ActiveRecord::Migration[8.1]
  def change
    add_column :games, :source_locale, :string, default: "ru", null: false
    add_column :games, :fallback_chains, :jsonb, default: {}, null: false

    add_reference :source_files, :game, foreign_key: true
    add_column :source_files, :relative_path, :string

    add_column :translation_keys, :outdated, :boolean, default: false, null: false
  end
end
