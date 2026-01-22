module Main (main) where

import System.Environment (getArgs)

import Command (parseCommand)
import Handler (runCommand)

-- | メインエントリポイント
-- IOモナドを使ってコマンドライン引数を取得し、処理を実行
main :: IO ()
main = do
  args <- getArgs
  case parseCommand args of
    Just cmd -> runCommand cmd
    Nothing  -> putStrLn "Unknown command. Use 'todo help' for usage information."
