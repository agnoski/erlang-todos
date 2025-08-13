-module(todos).
-export([add_todo/2, complete_todo/1, store_todo/0, load_todos/0]).

add_todo(Action, Storage_PID) ->
  Todo = #{action => list_to_binary(Action), creationTimestamp => erlang:system_time()},
  Storage_PID ! {newtodo, Todo}.

complete_todo(Todo) ->
  Todo#{completionTimestamp => erlang:system_time()}.

load_todos() ->
  {ok, JSON} = file:read_file("todos.json"),
  json:decode(JSON).

store_todo() ->
  receive
    {newtodo, Todo} -> 
      JSONPATH = "todos.json",
      {ok, JSON} = file:read_file(JSONPATH),
      Todos = json:decode(JSON),
      NewTodos = [Todo | Todos],
      io:put_chars(json:format(NewTodos)),
      NewJsonData = json:encode(NewTodos),
      file:write_file(JSONPATH, io_lib:fwrite("~ts\n", [NewJsonData])),
      store_todo()
  end.
