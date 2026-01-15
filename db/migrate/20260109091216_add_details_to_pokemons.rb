class AddDetailsToPokemons < ActiveRecord::Migration[8.1]
  def change
    add_column :pokemons, :pokemon_number, :integer
    add_column :pokemons, :color, :string
  end
end

#db/migrate/20260109091216_add_description_to_products
class AddDescriptionToProducts < ActiveRecord::Migration[8.1]
  def change
    add_column :products, :description, :text
  end
end

class RemoveDescriptionToProducts <ActiveRecord::Migration[8.1]
	def change
    revert AddDescriptionToProducts
	end
end