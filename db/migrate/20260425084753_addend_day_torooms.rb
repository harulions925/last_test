class AddendDayTorooms < ActiveRecord::Migration[7.2]
  def change
    create_table :users do |t|
      t.date :end_day
  end
end
