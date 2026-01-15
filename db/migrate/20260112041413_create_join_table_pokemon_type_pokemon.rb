class CreateJoinTablePokemonTypePokemon < ActiveRecord::Migration[8.1]
  def change
    create_join_table :pokemon_types, :pokemons do |t|
      t.index [:pokemon_type_id, :pokemon_id]
      t.index [:pokemon_id, :pokemon_type_id]
    end
  end
end
