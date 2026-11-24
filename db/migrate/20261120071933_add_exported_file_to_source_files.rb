class AddExportedFileToSourceFiles < ActiveRecord::Migration[8.1]
  def change
    add_column :source_files, :exported_file, :string
  end
end
