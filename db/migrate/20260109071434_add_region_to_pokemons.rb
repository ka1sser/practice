class AddRegionToPokemons < ActiveRecord::Migration[8.1]
  def change
    add_column :pokemons, :region, :string
  end
end
