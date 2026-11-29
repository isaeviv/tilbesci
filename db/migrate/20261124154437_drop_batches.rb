class DropBatches < ActiveRecord::Migration[8.1]
  def change
    change_column_null :source_files, :game_id, false

    remove_reference :source_files, :batch, foreign_key: true
    remove_reference :translation_keys, :batch
    remove_reference :translations, :batch

    drop_table :batches
  end
end
