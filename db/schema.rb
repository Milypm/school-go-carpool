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

ActiveRecord::Schema[8.0].define(version: 2026_09_24_173743) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "active_storage_attachments", force: :cascade do |t|
    t.string "name", null: false
    t.string "record_type", null: false
    t.bigint "record_id", null: false
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.string "key", null: false
    t.string "filename", null: false
    t.string "content_type"
    t.text "metadata"
    t.string "service_name", null: false
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.datetime "created_at", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "children", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "first_name"
    t.string "last_name"
    t.integer "age"
    t.string "grade"
    t.string "school_name"
    t.text "special_needs"
    t.text "medical_conditions"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.text "home_address"
    t.index ["user_id", "created_at"], name: "index_children_on_user_id_and_created_at"
    t.index ["user_id"], name: "index_children_on_user_id"
  end

  create_table "driver_applications", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.text "personal_details"
    t.integer "status", default: 0
    t.text "admin_notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "vehicle_make", limit: 100
    t.string "vehicle_model", limit: 100
    t.integer "vehicle_year"
    t.string "vehicle_color", limit: 50
    t.string "license_plate", limit: 20
    t.integer "seat_capacity"
    t.string "insurance_provider", limit: 100
    t.string "insurance_policy_number", limit: 100
    t.date "insurance_expiration_date"
    t.index ["user_id", "status"], name: "index_driver_applications_on_user_id_and_status"
    t.index ["user_id"], name: "index_driver_applications_on_user_id"
  end

  create_table "rider_verifications", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "parent_name"
    t.string "parent_phone"
    t.string "emergency_contact"
    t.string "emergency_contact_phone"
    t.text "address"
    t.text "additional_notes"
    t.integer "status", default: 0
    t.text "admin_notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id", "status"], name: "index_rider_verifications_on_user_id_and_status"
    t.index ["user_id"], name: "index_rider_verifications_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "first_name"
    t.string "last_name"
    t.string "phone"
    t.string "avatar"
    t.boolean "active", default: true
    t.string "roles", default: ["rider"], array: true
    t.string "provider"
    t.string "uid"
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["phone"], name: "index_users_on_phone", unique: true
    t.index ["provider", "uid"], name: "index_users_on_provider_and_uid", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "children", "users"
  add_foreign_key "driver_applications", "users"
  add_foreign_key "rider_verifications", "users"
end
