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

ActiveRecord::Schema[8.1].define(version: 2026_01_14_102546) do
  create_table "abilities", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "damage"
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "abilities_pokemons", id: false, force: :cascade do |t|
    t.integer "ability_id", null: false
    t.integer "pokemon_id", null: false
  end

  create_table "pokemon_types", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "pokemon_types_pokemons", id: false, force: :cascade do |t|
    t.integer "pokemon_id", null: false
    t.integer "pokemon_type_id", null: false
    t.index ["pokemon_id", "pokemon_type_id"], name: "index_pokemon_types_pokemons_on_pokemon_id_and_pokemon_type_id"
    t.index ["pokemon_type_id", "pokemon_id"], name: "index_pokemon_types_pokemons_on_pokemon_type_id_and_pokemon_id"
  end

  create_table "pokemons", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.integer "pokemon_number"
    t.string "region"
    t.integer "trainer_id"
    t.datetime "updated_at", null: false
    t.index ["trainer_id"], name: "index_pokemons_on_trainer_id"
  end

  create_table "trainers", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "vehicles", force: :cascade do |t|
    t.string "color"
    t.datetime "created_at", null: false
    t.decimal "price", precision: 10, scale: 2
    t.string "type"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "pokemons", "trainers"
end
