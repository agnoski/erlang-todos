# Todos - Erlang Todo List Manager

A simple Erlang module for managing todos with JSON persistence.

## Prerequisites

- Erlang/OTP installed
- A `todos.json` file in the same directory (create an empty array `[]` if it doesn't exist)

## Functions

### `add_todo/2`
Adds a new todo item to the storage process.

```erlang
todos:add_todo("Buy groceries", StoragePID).
```

- `Action`: String description of the todo
- `Storage_PID`: Process ID of the storage process

### `complete_todo/1`
Marks a todo as completed by adding a completion timestamp.

```erlang
CompletedTodo = todos:complete_todo(Todo).
```

- `Todo`: Todo map to mark as complete
- Returns: Updated todo with `completionTimestamp`

### `load_todos/0`
Loads all todos from the JSON file.

```erlang
Todos = todos:load_todos().
```

### `store_todo/0`
Storage process that listens for new todos and persists them to JSON.

```erlang
StoragePID = spawn(todos, store_todo, []).
```

## Usage Example

```erlang
% Compile module
c(todos).

% Start the storage process
StoragePID = spawn(todos, store_todo, []).

% Add todos
todos:add_todo("Learn Erlang", StoragePID).
todos:add_todo("Write documentation", StoragePID).

% Load todos
AllTodos = todos:load_todos().

% Complete a todo
[FirstTodo | _] = AllTodos,
CompletedTodo = todos:complete_todo(FirstTodo).
```

## Data Format

Todos are stored as maps with:
- `action`: Binary string of the todo description
- `creationTimestamp`: System time when created
- `completionTimestamp`: System time when completed (optional)
