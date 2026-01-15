class ChangePokemonNumberInPokemons < ActiveRecord::Migration[8.1]
  def change
    change_column :pokemons, :pokemon_number, :string
  end
end
