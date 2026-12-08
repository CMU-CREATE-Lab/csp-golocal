class AddSustainedPracticesToBusiness < ActiveRecord::Migration[8.1]
  def change
    add_column :businesses, :sustained_practices, :boolean, default: false, null: false
  end
end
