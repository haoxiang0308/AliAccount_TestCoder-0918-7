import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveData(String url) async {
  try {
    // 创建HttpClient实例
    HttpClient client = HttpClient();
    
    // 发起HTTP请求
    HttpClientRequest request = await client.getUrl(Uri.parse(url));
    HttpClientResponse response = await request.close();
    
    // 检查响应状态
    if (response.statusCode != 200) {
      client.close();
      throw Exception('HTTP请求失败，状态码: ${response.statusCode}');
    }
    
    // 读取响应数据
    String responseBody = await response.transform(utf8.decoder).join();
    client.close();
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 将数据保存到.dart文件
    File file = File('/workspace/$randomFileName.dart');
    await file.writeAsString(responseBody);
    
    print('数据已成功保存到: $randomFileName.dart');
    return randomFileName;
  } catch (e) {
    print('获取或保存数据时发生错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  StringBuffer buffer = StringBuffer();
  
  // 生成8位随机字符
  for (int i = 0; i < 8; i++) {
    buffer.write(chars[random.nextInt(chars.length)]);
  }
  
  return buffer.toString();
}

/// 示例使用
void main() async {
  try {
    // 示例：获取JSONPlaceholder的用户数据
    String fileName = await fetchAndSaveData('https://jsonplaceholder.typicode.com/users');
    print('完成！数据已保存到文件: $fileName.dart');
  } catch (e) {
    print('主函数执行失败: $e');
  }
}

// 为了使用HttpClient，我们需要导入dart:io
// 注意：HttpClient在dart:io包中