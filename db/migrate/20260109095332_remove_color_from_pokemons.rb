class RemoveColorFromPokemons < ActiveRecord::Migration[8.1]
  def change
    remove_column :pokemons, :color, :string
  end
end
