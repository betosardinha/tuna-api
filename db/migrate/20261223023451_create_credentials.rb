class CreateCredentials < ActiveRecord::Migration[8.1]
  def change
    create_table :credentials, id: :uuid, default: -> { "uuidv7()" } do |t|
      t.string :email, null: false
      t.string :password_digest, null: false

      t.datetime :verified_at

      t.references :identity, null: false, foreign_key: true, type: :uuid

      t.timestamps
    end

    add_index :credentials, :email, unique: true
  end
end
