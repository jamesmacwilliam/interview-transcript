class CreateLanguageModels < ActiveRecord::Migration[7.2]
  def change
    create_table :language_models do |t|
      t.string :openrouter_name
      t.string :title

      t.timestamps
    end

    add_index :language_models, :openrouter_name, unique: true
  end
end
