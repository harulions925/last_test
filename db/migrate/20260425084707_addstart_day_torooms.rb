class AddstartDayTorooms < ActiveRecord::Migration[7.2]
  def change
    create_table :users do |t|
      t.date :start_day
  end
end
