{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE OverloadedStrings #-}

module Todo
  ( Todo(..)
  , formatTodo
  ) where

import Data.Aeson (FromJSON, ToJSON)
import Data.Text (Text)
import qualified Data.Text as T
import GHC.Generics (Generic)

-- | Todo型の定義
-- 代数的データ型(ADT)の例: レコード構文を使った直積型
data Todo = Todo
  { todoId   :: Int    -- ^ タスクの一意識別子
  , todoText :: Text   -- ^ タスクの内容
  , todoDone :: Bool   -- ^ 完了フラグ
  } deriving (Show, Eq, Generic)

-- | AesonのToJSON/FromJSON型クラスのインスタンス
-- Genericを使った自動導出で、JSONシリアライズが可能になる
instance ToJSON Todo
instance FromJSON Todo

-- | Todoを表示用の文字列に変換する純粋関数
formatTodo :: Todo -> String
formatTodo todo =
  let status = if todoDone todo then "[x]" else "[ ]"
      idStr  = show (todoId todo)
  in status ++ " " ++ idStr ++ ": " ++ T.unpack (todoText todo)
