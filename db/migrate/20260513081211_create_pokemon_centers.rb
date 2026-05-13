class CreatePokemonCenters < ActiveRecord::Migration[8.1]
  def change
    create_table :pokemon_centers do |t|
      t.string :name
      t.string :banner_url

      t.timestamps
    end
  end
end
