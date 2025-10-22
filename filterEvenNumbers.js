const fs = require('fs');
const path = require('path');

/**
 * 过滤数组中的偶数并保存到随机命名的文件中
 * @param {number[]} array - 输入的数字数组
 * @param {string} [directory='./'] - 保存文件的目录，默认为当前目录
 * @returns {string} 返回保存文件的路径
 */
function filterAndSaveEvenNumbers(array, directory = './') {
  // 验证输入参数
  if (!Array.isArray(array)) {
    throw new Error('第一个参数必须是数组');
  }
  
  if (typeof directory !== 'string') {
    throw new Error('目录参数必须是字符串');
  }
  
  // 检查目录是否存在
  if (!fs.existsSync(directory)) {
    throw new Error(`目录不存在: ${directory}`);
  }
  
  // 过滤出偶数
  const evenNumbers = array.filter(num => {
    // 确保元素是数字
    if (typeof num !== 'number' || isNaN(num)) {
      console.warn(`警告: 数组中包含非数字值 "${num}"，已跳过`);
      return false;
    }
    return num % 2 === 0;
  });
  
  // 生成随机文件名
  const randomFileName = `even_numbers_${Date.now()}_${Math.floor(Math.random() * 10000)}.json`;
  const filePath = path.join(directory, randomFileName);
  
  // 将偶数数组转换为JSON并保存到文件
  const dataToSave = {
    originalArray: array,
    evenNumbers: evenNumbers,
    count: evenNumbers.length,
    timestamp: new Date().toISOString()
  };
  
  try {
    fs.writeFileSync(filePath, JSON.stringify(dataToSave, null, 2));
    console.log(`偶数已过滤并保存到文件: ${filePath}`);
    console.log(`原始数组: [${array.join(', ')}]`);
    console.log(`偶数数组: [${evenNumbers.join(', ')}]`);
    console.log(`偶数个数: ${evenNumbers.length}`);
    
    return filePath;
  } catch (error) {
    throw new Error(`写入文件时发生错误: ${error.message}`);
  }
}

// 示例使用
const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
const savedFilePath = filterAndSaveEvenNumbers(testArray);

module.exports = { filterAndSaveEvenNumbers };