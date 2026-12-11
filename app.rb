require 'debug'
require 'awesome_print'

class App < Sinatra::Base
  register Sinatra::Reloader

  def db
    return @db if @db

    @db = SQLite3::Database.new(DB_PATH)
    @db.results_as_hash = true

    @db
  end

  def todo(id)
    db.execute('SELECT * FROM todos WHERE id=?', id).first
  end

  def tag(id)
    db.execute('SELECT * FROM tags WHERE id=?', id).first
  end

  def todos
    db.execute('SELECT * FROM todos')
  end

  def tags
    db.execute('SELECT * FROM tags')
  end

  def tags_from_todo(todo_id)
    db.execute('
      SELECT tags.*
      FROM rel
      INNER JOIN tags ON tags.id = rel.tag_id
      WHERE todo_id=?', todo_id)
  end

  def todos_from_tag(tag_id)
    db.execute('
      SELECT todos.*
      FROM rel
      INNER JOIN todos ON todos.id = rel.todo_id
      WHERE tag_id=?', tag_id)
  end

  get '/' do
    redirect(:'/todos')
  end

  get '/todos/' do
    @todos = todos
    erb(:'todos/index')
  end
  
  get '/tags/' do
    @tags = tags
    erb(:'tags/index')
  end

  get '/todos/new' do
    erb(:'todos/new')
  end

  get '/todos/:id/edit' do |id|
    @todo = todo id
    erb(:'todos/edit')
  end

  get '/todos/:id' do |id|
    @todo = todo id
    @tags = tags_from_todo id
    erb(:'todos/show')
  end

  get '/tags/:id' do |id|  
    @tag = tag id
    @todos = todos_from_tag id
    erb(:'tags/show')
  end

  post '/todos/:id/update' do
    db.execute('UPDATE todos SET name=?, desc=? WHERE id=?', params.values)
    redirect(:'/todos')
  end

  post '/todos/:id/delete' do |id|
    db.execute('UPDATE todos SET completed=1 WHERE id=?', id)
    redirect(:'/todos')
  end

  post '/todos' do
    values = params.values
    values.append(0)

    db.execute('INSERT INTO todos (name, desc, completed) VALUES (?, ?, ?)', values)
    redirect(:'/todos') 
  end
end
