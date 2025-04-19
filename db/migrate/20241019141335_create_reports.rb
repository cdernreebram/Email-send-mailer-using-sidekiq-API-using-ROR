class CreateReports < ActiveRecord::Migration[7.2]
  def change
    create_table :reports do |t|
      t.string :title
      t.string :content

      t.timestamps
    end
  end
end
