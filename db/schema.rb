# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_11_24_154627) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "exports", force: :cascade do |t|
    t.bigint "game_id", null: false
    t.string "locale", null: false
    t.jsonb "fallback_locales", default: [], null: false
    t.integer "version", null: false
    t.string "name"
    t.string "status", default: "queued", null: false
    t.string "file"
    t.jsonb "stats", default: {}, null: false
    t.text "error_message"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["game_id", "locale", "version"], name: "index_exports_on_game_id_and_locale_and_version", unique: true
    t.index ["game_id"], name: "index_exports_on_game_id"
  end

  create_table "games", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "source_locale", default: "ru", null: false
    t.jsonb "fallback_chains", default: {}, null: false
  end

  create_table "source_files", force: :cascade do |t|
    t.string "file"
    t.integer "status", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "exported_file"
    t.bigint "game_id", null: false
    t.string "relative_path"
    t.index ["game_id"], name: "index_source_files_on_game_id"
  end

  create_table "translation_keys", force: :cascade do |t|
    t.string "name"
    t.text "description"
    t.string "state"
    t.integer "game_id"
    t.boolean "translated"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "source_file_id"
    t.boolean "outdated", default: false, null: false
    t.index ["source_file_id"], name: "index_translation_keys_on_source_file_id"
  end

  create_table "translations", force: :cascade do |t|
    t.integer "translation_key_id"
    t.string "locale"
    t.text "value"
    t.string "state"
    t.string "source"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["locale", "state"], name: "index_translations_on_locale_and_state"
    t.index ["locale"], name: "index_translations_on_locale"
    t.index ["state"], name: "index_translations_on_state"
    t.index ["translation_key_id", "locale"], name: "index_translations_on_translation_key_id_and_locale", unique: true
  end

  add_foreign_key "exports", "games"
  add_foreign_key "source_files", "games"
  add_foreign_key "translation_keys", "source_files"
end
