class CreatePokemons < ActiveRecord::Migration[8.1]
  def change
    create_table :pokemons do |t|
      t.string :name
      t.string :image_url
      t.string :element
      t.references :pokemon_center, null: false, foreign_key: true

      t.timestamps
    end
  end
end
