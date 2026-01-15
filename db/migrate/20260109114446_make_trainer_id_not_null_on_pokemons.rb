class MakeTrainerIdNotNullOnPokemons < ActiveRecord::Migration[7.1]
  def change
    change_column_null :pokemons, :trainer_id, false
  end
end
