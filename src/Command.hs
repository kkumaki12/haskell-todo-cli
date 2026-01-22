{-# LANGUAGE OverloadedStrings #-}

module Command
  ( Command(..)
  , parseCommand
  ) where

import Data.Text (Text)
import qualified Data.Text as T
import Text.Read (readMaybe)

-- | コマンドを表す代数的データ型（直和型）
-- パターンマッチングで各コマンドを処理できる
data Command
  = Add Text      -- ^ タスクを追加
  | List          -- ^ 全タスクを一覧表示
  | Done Int      -- ^ タスクを完了にする（番号指定）
  | Delete Int    -- ^ タスクを削除（番号指定）
  | Help          -- ^ ヘルプを表示
  deriving (Show, Eq)

-- | コマンドライン引数をパースする純粋関数
-- Maybe型を使って、パース失敗をNothingで表現
parseCommand :: [String] -> Maybe Command
parseCommand args = case args of
  -- パターンマッチング: リストの構造に基づいて処理を分岐
  ["add"]           -> Nothing  -- テキストがない場合は失敗
  ("add" : rest)    -> Just $ Add (T.pack $ unwords rest)
  ["list"]          -> Just List
  ["done", numStr]  -> Done <$> readMaybe numStr
  ["delete", numStr] -> Delete <$> readMaybe numStr
  ["help"]          -> Just Help
  []                -> Just Help
  _                 -> Nothing
