-- Haskell 列表操作演示
-- 展示列表的创建、基本操作、高阶函数

main :: IO ()
main = do
    -- 列表创建
    putStrLn "=== 列表创建 ==="
    let emptyList = [] :: [Int]
    let list1 = [1, 2, 3, 4, 5]
    let list2 = [1..10]
    let list3 = [1,3..20]  -- 步长为2
    let list4 = ['a'..'z']

    putStrLn $ "空列表: " ++ show emptyList
    putStrLn $ "[1,2,3,4,5]: " ++ show list1
    putStrLn $ "[1..10]: " ++ show list2
    putStrLn $ "[1,3..20]: " ++ show list3
    putStrLn $ "[a..z]: " ++ show list4

    -- 列表索引
    putStrLn "\n=== 列表索引 ==="
    putStrLn $ "list1 !! 0: " ++ show (list1 !! 0)
    putStrLn $ "head list1: " ++ show (head list1)
    putStrLn $ "last list1: " ++ show (last list1)
    putStrLn $ "tail list1: " ++ show (tail list1)
    putStrLn $ "init list1: " ++ show (init list1)

    -- 列表组合
    putStrLn "\n=== 列表组合 ==="
    let listA = [1, 2, 3]
    let listB = [4, 5, 6]
    putStrLn $ "[1,2,3] ++ [4,5,6]: " ++ show (listA ++ listB)
    putStrLn $ "1 : [2,3,4]: " ++ show (1 : [2, 3, 4])

    -- 列表长度和检查
    putStrLn "\n=== 列表长度和检查 ==="
    putStrLn $ "length [1..10]: " ++ show (length [1..10])
    putStrLn $ "null []: " ++ show (null [])
    putStrLn $ "null [1]: " ++ show (null [1])
    putStrLn $ "elem 3 [1..5]: " ++ show (elem 3 [1..5])
    putStrLn $ "elem 10 [1..5]: " ++ show (elem 10 [1..5])

    -- 列表切片
    putStrLn "\n=== 列表切片 ==="
    let numbers = [1..10]
    putStrLn $ "take 3 [1..10]: " ++ show (take 3 numbers)
    putStrLn $ "drop 3 [1..10]: " ++ show (drop 3 numbers)
    putStrLn $ "splitAt 3 [1..10]: " ++ show (splitAt 3 numbers)
    putStrLn $ "takeWhile (< 5) [1..10]: " ++ show (takeWhile (< 5) numbers)
    putStrLn $ "dropWhile (> 5) [1..10]: " ++ show (dropWhile (> 5) numbers)

    -- 高阶函数
    putStrLn "\n=== 高阶函数 ==="
    let nums = [1, 2, 3, 4, 5]

    -- map
    putStrLn $ "map (*2) [1,2,3,4,5]: " ++ show (map (*2) nums)

    -- filter
    putStrLn $ "filter even [1..10]: " ++ show (filter even [1..10])

    -- fold
    putStrLn $ "foldl (+) 0 [1..5]: " ++ show (foldl (+) 0 [1..5])
    putStrLn $ "foldr (-) 0 [1,2,3]: " ++ show (foldr (-) 0 [1, 2, 3])

    -- zip
    putStrLn $ "zip [1,2,3] ['a','b','c']: " ++ show (zip [1,2,3] ['a','b','c'])

    -- 列表推导式
    putStrLn "\n=== 列表推导式 ==="
    putStrLn $ "[x*2 | x <- [1..5]]: " ++ show [x*2 | x <- [1..5]]
    putStrLn $ "[x | x <- [1..10], even x]: " ++ show [x | x <- [1..10], even x]
    putStrLn $ "[x+y | x <- [1..3], y <- [10,20]]: " ++ show [x+y | x <- [1..3], y <- [10,20]]

    -- 更多操作
    putStrLn "\n=== 更多操作 ==="
    putStrLn $ "reverse [1..5]: " ++ show (reverse [1..5])
    putStrLn $ "sort [3,1,4,1,5,9]: " ++ show (sort [3,1,4,1,5,9])
    putStrLn $ "maximum [1..10]: " ++ show (maximum [1..10])
    putStrLn $ "minimum [1..10]: " ++ show (minimum [1..10])
    putStrLn $ "sum [1..10]: " ++ show (sum [1..10])
    putStrLn $ "product [1..5]: " ++ show (product [1..5])
    putStrLn $ "and [True, True, False]: " ++ show (and [True, True, False])
    putStrLn $ "or [False, True, False]: " ++ show (or [False, True, False])

    putStrLn "\n列表操作演示完成!"

-- 排序函数
sort :: Ord a => [a] -> [a]
sort [] = []
sort (x:xs) = sort (filter (< x) xs) ++ [x] ++ sort (filter (>= x) xs)
