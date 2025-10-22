const { filterAndSaveEvenNumbers } = require('./filterEvenNumbers.js');

console.log('测试错误处理功能：\n');

// 测试1: 非数组输入
try {
  filterAndSaveEvenNumbers('not an array');
} catch (error) {
  console.log('✓ 测试1 - 非数组输入错误处理:', error.message);
}

// 测试2: 包含非数字值的数组
console.log('\n测试2 - 包含非数字值的数组:');
filterAndSaveEvenNumbers([1, 2, 'hello', 4, 5, 6, null, 8]);

// 测试3: 正常功能
console.log('\n测试3 - 正常功能:');
filterAndSaveEvenNumbers([10, 15, 20, 25, 30]);