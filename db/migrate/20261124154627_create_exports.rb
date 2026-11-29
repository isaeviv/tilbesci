class CreateExports < ActiveRecord::Migration[8.1]
  def change
    create_table :exports do |t|
      t.references :game, null: false, foreign_key: true
      t.string :locale, null: false
      t.jsonb :fallback_locales, default: [], null: false
      t.integer :version, null: false
      t.string :name # опциональное кодовое имя релиза
      t.string :status, default: "queued", null: false
      t.string :file # под CarrierWave FileUploader
      t.jsonb :stats, default: {}, null: false
      t.text :error_message

      t.timestamps
    end

    add_index :exports, [:game_id, :locale, :version], unique: true
  end
end
