{-# LANGUAGE OverloadedStrings #-}

module Handler
  ( -- * 純粋関数（ビジネスロジック）
    addTodo
  , markDone
  , deleteTodo
  , nextId
    -- * IO関数（副作用を含む処理）
  , runCommand
  ) where

import Data.Text (Text)

import Command (Command(..))
import Storage (defaultFilePath, loadTodos, saveTodos)
import Todo (Todo(..), formatTodo)

-- ============================================================
-- 純粋関数: ビジネスロジック（副作用なし）
-- ============================================================

-- | 次のTodo IDを計算する
-- リスト操作: maximum関数とmap関数の使用例
nextId :: [Todo] -> Int
nextId [] = 1
nextId todos = maximum (map todoId todos) + 1

-- | 新しいTodoをリストに追加する
-- 純粋関数: 新しいリストを返す（元のリストは変更しない）
addTodo :: Text -> [Todo] -> [Todo]
addTodo text todos =
  let newTodo = Todo
        { todoId   = nextId todos
        , todoText = text
        , todoDone = False
        }
  in todos ++ [newTodo]

-- | 指定したIDのTodoを完了にする
-- リスト操作: map関数でリスト内の要素を変換
markDone :: Int -> [Todo] -> [Todo]
markDone targetId = map updateTodo
  where
    updateTodo todo
      | todoId todo == targetId = todo { todoDone = True }
      | otherwise               = todo

-- | 指定したIDのTodoを削除する
-- リスト操作: filter関数で条件に合う要素だけを残す
deleteTodo :: Int -> [Todo] -> [Todo]
deleteTodo targetId = filter (\todo -> todoId todo /= targetId)

-- ============================================================
-- IO関数: 副作用を含む処理（ファイル読み書き、画面出力）
-- ============================================================

-- | コマンドを実行する（IOモナド）
-- パターンマッチングでコマンドごとの処理を分岐
runCommand :: Command -> IO ()
runCommand cmd = do
  filePath <- defaultFilePath
  todos <- loadTodos filePath

  case cmd of
    Add text -> do
      let newTodos = addTodo text todos
      saveTodos filePath newTodos
      putStrLn $ "Added: " ++ show text

    List -> do
      if null todos
        then putStrLn "No todos yet. Add one with 'todo add <task>'"
        else mapM_ (putStrLn . formatTodo) todos

    Done targetId -> do
      let exists = any (\t -> todoId t == targetId) todos
      if exists
        then do
          let newTodos = markDone targetId todos
          saveTodos filePath newTodos
          putStrLn $ "Marked todo #" ++ show targetId ++ " as done"
        else putStrLn $ "Todo #" ++ show targetId ++ " not found"

    Delete targetId -> do
      let exists = any (\t -> todoId t == targetId) todos
      if exists
        then do
          let newTodos = deleteTodo targetId todos
          saveTodos filePath newTodos
          putStrLn $ "Deleted todo #" ++ show targetId
        else putStrLn $ "Todo #" ++ show targetId ++ " not found"

    Help -> printHelp

-- | ヘルプメッセージを表示
printHelp :: IO ()
printHelp = putStrLn $ unlines
  [ "TODO CLI - A simple task manager"
  , ""
  , "Usage:"
  , "  todo add <task>    Add a new task"
  , "  todo list          List all tasks"
  , "  todo done <id>     Mark a task as done"
  , "  todo delete <id>   Delete a task"
  , "  todo help          Show this help message"
  ]
