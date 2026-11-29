class BackfillGameLinksFromBatches < ActiveRecord::Migration[8.1]
  def change
    execute <<~SQL
      UPDATE games
      SET source_locale = sub.source_locale
      FROM (
        SELECT DISTINCT ON (game_id) game_id, source_locale
        FROM batches
        WHERE source_locale IS NOT NULL
        ORDER BY game_id, created_at DESC
      ) sub
      WHERE games.id = sub.game_id;
    SQL

    execute <<~SQL
      UPDATE source_files
      SET game_id = batches.game_id
      FROM batches
      WHERE source_files.batch_id = batches.id;
    SQL
  end
end
