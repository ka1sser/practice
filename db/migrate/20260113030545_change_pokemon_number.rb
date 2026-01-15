class ChangePokemonNumber < ActiveRecord::Migration[8.1]
  def change
    reversible do |direction|
      change_table :pokemons do |t|
        direction.up {t.change :pokemon_number, :integer}
        direction.down {t.change :pokemon_number, :string}
      end
    end
  end
end
