# Elixir 编译时信息宏示例

这个项目演示了一个Elixir宏，它在编译时收集并保存信息。

## 文件说明

- `macro_example.ex`：包含宏定义和使用示例的文件
- `compile_example.exs`：演示如何使用宏的脚本
- 随机命名的 `.ex` 文件：宏执行时生成的文件（例如 `eb2960dcff93277a.ex`）

## 宏功能

`CompileTimeMacro.print_and_save_compile_info/0` 宏在编译时执行以下操作：

1. 收集编译时信息：
   - 文件名
   - 模块名
   - 函数名
   - 行号
   - 时间戳

2. 在编译时打印信息到控制台

3. 生成一个随机命名的 `.ex` 文件并将信息保存到其中

## 工作原理

宏使用 `__CALLER__` 特殊形式来获取编译时上下文信息，包括：
- `__CALLER__.file`：当前文件名
- `__CALLER__.module`：当前模块名
- `__CALLER__.function`：当前函数名
- `__CALLER__.line`：当前行号

然后使用 `:crypto.strong_rand_bytes/1` 生成随机字节，并将其转换为十六进制字符串来创建随机文件名。

## 运行示例

```bash
cd /workspace
elixir compile_example.exs
```

这将：
1. 编译并执行宏
2. 在控制台打印编译时信息
3. 生成一个随机命名的 `.ex` 文件包含相同的信息