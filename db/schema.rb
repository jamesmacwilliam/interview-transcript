# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[7.2].define(version: 2025_09_27_095622) do
  create_table "conversation_messages", force: :cascade do |t|
    t.integer "conversation_id", null: false
    t.text "content"
    t.string "role"
    t.json "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["conversation_id"], name: "index_conversation_messages_on_conversation_id"
  end

  create_table "conversations", force: :cascade do |t|
    t.integer "transcript_id", null: false
    t.integer "language_model_id", null: false
    t.boolean "websearch"
    t.string "nickname"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["language_model_id"], name: "index_conversations_on_language_model_id"
    t.index ["nickname"], name: "index_conversations_on_nickname", unique: true
    t.index ["transcript_id"], name: "index_conversations_on_transcript_id"
  end

  create_table "language_models", force: :cascade do |t|
    t.string "openrouter_name"
    t.string "title"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["openrouter_name"], name: "index_language_models_on_openrouter_name", unique: true
  end

  create_table "transcripts", force: :cascade do |t|
    t.integer "user_id", null: false
    t.text "content"
    t.string "nickname"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_transcripts_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "conversation_messages", "conversations"
  add_foreign_key "conversations", "language_models"
  add_foreign_key "conversations", "transcripts"
  add_foreign_key "transcripts", "users"
end
