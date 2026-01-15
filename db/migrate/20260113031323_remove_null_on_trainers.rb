class RemoveNullOnTrainers < ActiveRecord::Migration[8.1]
  def change
    change_column_null :pokemons, :trainer_id, true
  end
end
