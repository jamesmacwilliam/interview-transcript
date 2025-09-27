class CreateConversations < ActiveRecord::Migration[7.2]
  def change
    create_table :conversations do |t|
      t.references :transcript, null: false, foreign_key: true
      t.references :language_model, null: false, foreign_key: true
      t.boolean :websearch
      t.string :nickname

      t.timestamps
    end

    add_index :conversations, :nickname, unique: { scope: :transcript_id }
  end
end
