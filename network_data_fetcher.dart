import 'dart:io';
import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 使用http包获取网络数据
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      String data = response.body;
      
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      
      // 将数据保存到.dart文件中
      File file = File(randomFileName);
      await file.writeAsString(data);
      
      print('数据已成功保存到: $randomFileName');
      return randomFileName;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('获取网络数据时发生错误: $e');
    rethrow;
  }
}

/// 生成随机.dart文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
  Random random = Random();
  
  String randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)])
      .join();
  
  return '${DateTime.now().millisecondsSinceEpoch}_$randomString.dart';
}

/// 主函数示例
void main() async {
  // 示例URL - 实际使用时替换为真实URL
  String url = 'https://httpbin.org/json'; // 这是一个返回JSON的测试API
  
  try {
    String fileName = await fetchAndSaveNetworkData(url);
    print('完成！数据已保存到文件: $fileName');
  } catch (e) {
    print('执行失败: $e');
  }
}