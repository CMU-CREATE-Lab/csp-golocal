class RenameSustainedPracticesToGreenPractices < ActiveRecord::Migration[8.1]
  def change
    rename_column :businesses, :sustained_practices, :green_practices
  end
end
