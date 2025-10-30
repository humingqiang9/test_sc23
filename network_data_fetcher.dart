import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步获取网络数据并保存到随机命名的.dart文件中
/// [url] 要获取数据的网络地址
/// [directory] 保存文件的目录路径，默认为当前目录
/// 返回生成的文件路径
Future<String> fetchNetworkDataAndSave(String url, {String directory = '.'}) async {
  try {
    print('正在从 $url 获取数据...');
    
    // 发起网络请求
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      String filePath = '$directory/$randomFileName.dart';
      
      // 将数据写入文件
      await File(filePath).writeAsString(response.body);
      
      print('数据已保存到: $filePath');
      return filePath;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('获取数据时发生错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  // 生成8位随机字符作为文件名
  String randomName = '';
  for (int i = 0; i < 8; i++) {
    randomName += chars[random.nextInt(chars.length)];
  }
  
  return randomName;
}

// 示例使用
void main() async {
  // 示例：获取一个公开API的数据并保存
  try {
    // 使用JSONPlaceholder API作为示例
    String filePath = await fetchNetworkDataAndSave(
      'https://jsonplaceholder.typicode.com/posts/1',
      directory: '/workspace',
    );
    print('成功保存文件: $filePath');
  } catch (e) {
    print('操作失败: $e');
  }
}