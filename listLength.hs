-- 递归函数计算列表长度
listLength :: [a] -> Int
listLength [] = 0
listLength (_:xs) = 1 + listLength xs

-- 测试函数
main :: IO ()
main = do
    let testList = [1, 2, 3, 4, 5]
    putStrLn $ "列表: " ++ show testList
    putStrLn $ "长度: " ++ show (listLength testList)
    
    -- 生成随机文件名并保存结果
    import System.Random
    randomName <- replicateM 10 (randomRIO ('a', 'z'))
    writeFile (randomName ++ ".txt") (show (listLength testList))
    putStrLn $ "结果已保存到文件: " ++ randomName ++ ".txt"
