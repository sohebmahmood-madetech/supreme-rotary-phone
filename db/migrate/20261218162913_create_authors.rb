class CreateAuthors < ActiveRecord::Migration[8.1]
  def change
    create_table :authors do |t|
      t.string :name, null: false
      t.text :bio
      t.string :slug

      t.timestamps
    end
    add_index :authors, :name
    add_index :authors, :slug, unique: true
  end
end
