require 'sqlite3'
require_relative '../config'

db = SQLite3::Database.new(DB_PATH)

puts "Använder databasen: #{DB_PATH}"
puts '🧹 Tar bort gamla tabeller...'
db.execute('DROP TABLE IF EXISTS todos')

puts '🧱 Skapar tabeller...'
db.execute('CREATE TABLE todos (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            desc TEXT,
            completed INTEGER DEFAULT 0 )')

db.execute('CREATE TABLE tags (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            desc TEXT )')

db.execute('CREATE TABLE rel (
            todo_id INTEGER,
            tag_id INTEGER )')

puts '🍎 Fyller på med data...'
db.execute('INSERT INTO todos (name, desc, completed) VALUES ("Köp mjölk", "3 lite mellanmjölk, eko", 1)')
db.execute('INSERT INTO todos (name, desc, completed) VALUES ("Köp julgran", "En rödgran", 0)')
db.execute('INSERT INTO todos (name, desc, completed) VALUES ("Pynta gran", "Glöm inte lamporna i granen och tomten", 0)')

db.execute('INSERT INTO tags (name, desc) VALUES ("Inköp", "Att köpa")')
db.execute('INSERT INTO tags (name, desc) VALUES ("Bråttom", "Gör på kort tid")')
db.execute('INSERT INTO tags (name, desc) VALUES ("Övrigt", "Passar inte i annan kategori")')

db.execute('INSERT INTO rel (todo_id, tag_id) VALUES (1, 1)')
db.execute('INSERT INTO rel (todo_id, tag_id) VALUES (1, 2)')
db.execute('INSERT INTO rel (todo_id, tag_id) VALUES (2, 1)')
db.execute('INSERT INTO rel (todo_id, tag_id) VALUES (3, 3)')

puts '✅ Databasen är seedad!'
