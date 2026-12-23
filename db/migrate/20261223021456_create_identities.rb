class CreateIdentities < ActiveRecord::Migration[8.1]
  def change
    create_table :identities, id: :uuid, default: -> { "uuidv7()" } do |t|
      t.string :name, null: false

      t.boolean :active, null: false, default: false

      t.timestamps
    end
  end
end
