# Dart 网络数据获取和保存程序

这个Dart程序演示了如何异步获取网络数据并将其保存到随机命名的.dart文件中。

## 功能特点

- 异步网络请求获取数据
- 生成随机文件名（10个字符长度）
- 将获取的数据保存到.dart文件
- 包含错误处理机制

## 文件说明

- `pubspec.yaml` - 项目依赖配置文件
- `bin/main.dart` - 主程序入口，获取单个API数据并保存
- `example_multiple_files.dart` - 示例程序，获取多个API数据并保存到多个随机命名文件
- `fetched_data/` - 保存生成的.dart文件的目录

## 使用方法

1. 安装Dart SDK
2. 获取依赖：`dart pub get`
3. 运行主程序：`dart run bin/main.dart`
4. 或运行示例程序：`dart run example_multiple_files.dart`

## 代码结构

- `generateRandomFileName()` - 生成随机文件名
- `fetchAndSaveData()` - 异步获取网络数据并保存到文件
- `main()` - 程序入口点

程序使用了 http 包进行网络请求，并添加了适当的请求头以避免403错误。