{-# LANGUAGE OverloadedStrings #-}

module Storage
  ( loadTodos
  , saveTodos
  , defaultFilePath
  ) where

import Data.Aeson (eitherDecodeStrict, encode)
import qualified Data.ByteString as BS
import qualified Data.ByteString.Lazy as LBS
import System.Directory (doesFileExist, getHomeDirectory)
import System.FilePath ((</>))

import Todo (Todo)

-- | デフォルトの保存先パス（~/.todo.json）
defaultFilePath :: IO FilePath
defaultFilePath = do
  home <- getHomeDirectory
  return $ home </> ".todo.json"

-- | ファイルからTodoリストを読み込む（IOモナド）
-- ファイルが存在しない場合は空のリストを返す
loadTodos :: FilePath -> IO [Todo]
loadTodos path = do
  exists <- doesFileExist path
  if exists
    then do
      content <- BS.readFile path
      case eitherDecodeStrict content of
        Right todos -> return todos
        Left err    -> do
          putStrLn $ "Warning: Failed to parse todo file: " ++ err
          return []
    else return []

-- | TodoリストをファイルにJSON形式で保存する（IOモナド）
saveTodos :: FilePath -> [Todo] -> IO ()
saveTodos path todos = LBS.writeFile path (encode todos)
