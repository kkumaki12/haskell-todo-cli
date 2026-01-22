# Haskell Development Patterns

このプロジェクトで使用するHaskellの設計パターンとベストプラクティス。

## 純粋関数とIOの分離

ビジネスロジックは純粋関数として実装し、IOは最小限に分離する：

```haskell
-- 純粋関数: テスト容易、推論容易
addTodo :: Text -> [Todo] -> [Todo]
markDone :: Int -> [Todo] -> [Todo]

-- IO関数: 副作用を含む処理のみ
runCommand :: Command -> IO ()
```

## 代数的データ型（ADT）

### 直積型（レコード）
```haskell
data Todo = Todo
  { todoId   :: Int
  , todoText :: Text
  , todoDone :: Bool
  } deriving (Show, Eq, Generic)
```

### 直和型（列挙）
```haskell
data Command
  = Add Text
  | List
  | Done Int
  | Delete Int
  | Help
```

## パターンマッチング

case式でコマンドを網羅的に処理：
```haskell
case cmd of
  Add text -> ...
  List     -> ...
  Done id  -> ...
```

## Maybe型によるエラー表現

パース失敗などは`Maybe`で表現し、`Nothing`で失敗を示す：
```haskell
parseCommand :: [String] -> Maybe Command
```

## JSON シリアライズ（Aeson）

`Generic`導出で自動的にJSON変換を実装：
```haskell
instance ToJSON Todo
instance FromJSON Todo
```

## リスト操作

- `map`: 要素の変換
- `filter`: 条件による絞り込み
- `any`: 存在チェック
