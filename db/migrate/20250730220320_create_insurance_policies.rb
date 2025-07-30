class CreateInsurancePolicies < ActiveRecord::Migration[8.0]
  def change
    create_table :insurance_policies do |t|
      t.string :number
      t.string :status, default: "draft"
      t.datetime :start_date
      t.datetime :end_date
      t.references :user, null: false, foreign_key: true
      t.timestamps
    end
  end
end
