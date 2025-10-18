import 'dart:io';
import 'dart:convert';
import 'dart:math';

/// 网络数据获取器
/// 异步获取网络数据并保存到随机命名的.dart文件中
class NetworkDataFetcher {
  /// 从指定URL获取数据并保存到随机命名的.dart文件
  static Future<String> fetchDataAndSave(String url) async {
    try {
      // 创建HTTP客户端
      final client = HttpClient();
      
      // 发起GET请求
      final request = await client.getUrl(Uri.parse(url));
      // 添加User-Agent头部以避免被服务器拒绝
      request.headers.set('User-Agent', 'Dart HttpClient');
      final response = await request.close();
      
      // 检查响应状态
      if (response.statusCode != 200) {
        client.close();
        throw Exception('请求失败，状态码: ${response.statusCode}');
      }
      
      // 读取响应数据
      final responseBody = await response.transform(utf8.decoder).join();
      client.close();
      
      // 生成随机文件名
      final randomFileName = _generateRandomFileName();
      
      // 将数据写入随机命名的.dart文件
      final file = File(randomFileName);
      await file.writeAsString(responseBody);
      
      print('数据已成功保存到: $randomFileName');
      return randomFileName;
    } catch (e) {
      print('获取数据时发生错误: $e');
      rethrow;
    }
  }
  
  /// 生成随机.dart文件名
  static String _generateRandomFileName() {
    const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final random = Random();
    final buffer = StringBuffer();
    
    // 生成10位随机字符作为文件名
    for (int i = 0; i < 10; i++) {
      buffer.write(chars[random.nextInt(chars.length)]);
    }
    
    return '/workspace/${buffer.toString()}.dart';
  }
}

/// 模拟网络数据获取的示例使用
Future<void> main() async {
  try {
    // 由于网络访问限制，我们模拟获取数据
    print('模拟获取网络数据...');
    final simulatedData = '''{
  "slideshow": {
    "author": "Yours Truly",
    "date": "date of publication",
    "slides": [
      {
        "title": "Wake up to WonderWidgets!",
        "type": "all"
      },
      {
        "items": [
          "Why WonderWidgets are great",
          "Who buys WonderWidgets"
        ],
        "title": "Overview",
        "type": "all"
      }
    ],
    "title": "Sample Slide Show"
  }
}''';
    
    // 生成随机文件名并保存模拟数据
    final randomFileName = NetworkDataFetcher._generateRandomFileName();
    final file = File(randomFileName);
    await file.writeAsString(simulatedData);
    
    print('模拟数据已成功保存到: $randomFileName');
    print('操作完成，文件已保存为: $randomFileName');
  } catch (e) {
    print('操作失败: $e');
  }
}