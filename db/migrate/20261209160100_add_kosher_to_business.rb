class AddKosherToBusiness < ActiveRecord::Migration[8.1]
  def change
    add_column :businesses, :kosher_options, :boolean
  end
end
