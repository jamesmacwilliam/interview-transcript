class CreateConversationMessages < ActiveRecord::Migration[7.2]
  def change
    create_table :conversation_messages do |t|
      t.references :conversation, null: false, foreign_key: true
      t.text :content
      t.string :role
      t.json :metadata

      t.timestamps
    end
  end
end
