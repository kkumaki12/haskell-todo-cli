# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Build Commands

```bash
# Build the project
stack build

# Run the CLI
stack exec todo-cli -- <command>

# Build and run in one step
stack run -- <command>

# Clean build artifacts
stack clean
```

## Docker Development

```bash
# Build and start container
docker compose up -d --build

# Run commands inside container
docker compose exec haskell stack build
docker compose exec haskell stack exec todo-cli -- list
```

## Architecture

This is a simple TODO CLI application demonstrating Haskell patterns including algebraic data types, pattern matching, and IO monad separation.

### Module Structure

- **Todo** (`src/Todo.hs`): Core data type with JSON serialization via Aeson/Generic deriving
- **Command** (`src/Command.hs`): Sum type representing CLI commands with pure parsing function
- **Handler** (`src/Handler.hs`): Business logic split into pure functions (addTodo, markDone, deleteTodo) and IO functions (runCommand)
- **Storage** (`src/Storage.hs`): JSON file persistence to `.todo.json`
- **Main** (`app/Main.hs`): Entry point connecting argument parsing to command execution

### Design Pattern

The codebase separates pure functions from IO:
- Pure business logic in Handler (list transformations)
- IO operations isolated in Storage (file read/write) and runCommand (orchestration)
- Command parsing is pure, returning `Maybe Command`
