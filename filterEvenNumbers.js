// JavaScript函数，用于过滤数组中的偶数
function filterEvenNumbers(arr) {
    // 使用filter方法筛选出偶数
    return arr.filter(num => num % 2 === 0);
}

// 函数用于生成随机文件名
function generateRandomFileName() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    for (let i = 0; i < 10; i++) {
        result += chars.charAt(Math.floor(Math.random() * chars.length));
    }
    return result + '.json';
}

// 函数将过滤的偶数保存到随机命名的文件中
function filterAndSave(arr) {
    const evenNumbers = filterEvenNumbers(arr);
    const randomFileName = generateRandomFileName();
    
    // 使用Node.js的文件系统模块
    const fs = require('fs');
    
    // 将偶数数组写入随机命名的文件
    fs.writeFileSync(randomFileName, JSON.stringify(evenNumbers), 'utf8');
    
    console.log(`偶数已过滤并保存到文件: ${randomFileName}`);
    console.log(`过滤出的偶数: ${JSON.stringify(evenNumbers)}`);
    
    return {
        fileName: randomFileName,
        evenNumbers: evenNumbers
    };
}

// 示例用法
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
filterAndSave(numbers);

// 导出函数以便在其他地方使用
module.exports = {
    filterEvenNumbers,
    filterAndSave,
    generateRandomFileName
};