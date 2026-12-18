class CreateBooks < ActiveRecord::Migration[8.1]
  def change
    create_table :books do |t|
      t.string :title, null: false
      t.references :author, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.string :genre
      t.date :published_on
      t.integer :pages
      t.text :summary
      t.string :slug

      t.timestamps
    end
    add_index :books, :slug, unique: true
    add_index :books, :genre
  end
end
