# 偶数过滤器

这是一个JavaScript函数，用于从数组中过滤偶数并将其保存到随机命名的JSON文件中。

## 功能

- 过滤输入数组中的所有偶数
- 生成包含过滤结果的JSON文件
- 文件名随机生成，格式为 `even_numbers_[时间戳]_[随机数].json`
- 包含原始数组、偶数数组和偶数计数信息

## 使用方法

```javascript
const { filterAndSaveEvenNumbers } = require('./filterEvenNumbers.js');

// 示例
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const filePath = filterAndSaveEvenNumbers(numbers);
// 会生成类似 even_numbers_1623456789012_3456.json 的文件
```

## 参数

- `array`: 要过滤的数字数组
- `directory` (可选): 保存文件的目录，默认为当前目录 ('./')

## 输出文件内容

生成的JSON文件包含以下字段：
- `originalArray`: 原始输入数组
- `evenNumbers`: 过滤后的偶数数组
- `count`: 偶数的个数
- `timestamp`: 生成文件的时间戳

## 错误处理

- 验证输入是否为数组
- 验证目录是否存在
- 跳过非数字值并给出警告
- 处理文件写入错误