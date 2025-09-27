class CreateTranscripts < ActiveRecord::Migration[7.2]
  def change
    create_table :transcripts do |t|
      t.references :user, null: false, foreign_key: true
      t.text :content
      t.string :nickname

      t.timestamps
    end
  end
end
