import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步获取网络数据并保存到随机命名的.dart文件中
/// [url] - 要获取数据的网络URL
/// 返回生成的文件名
Future<String> fetchNetworkDataAndSave(String url) async {
  try {
    // 创建HTTP客户端
    final client = HttpClient();
    
    // 发起GET请求
    final request = await client.getUrl(Uri.parse(url));
    // 设置请求头
    request.headers.set('User-Agent', 'Dart HttpClient');
    request.headers.set('Accept', 'application/json');
    
    // 设置请求超时和连接属性
    request.persistentConnection = false;
    
    // 等待响应并设置超时
    final response = await request.close().timeout(
      Duration(seconds: 15),
      onTimeout: () {
        client.close();
        throw TimeoutException('请求超时', Duration(seconds: 15));
      },
    );
    
    // 检查响应状态
    if (response.statusCode != 200) {
      client.close();
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
    
    // 读取响应数据
    final responseBody = await response.transform(utf8.decoder).join();
    
    // 生成随机文件名
    final random = Random();
    final randomFileName = 'data_${random.nextInt(1000000)}.dart';
    
    // 创建文件并写入数据
    final file = File(randomFileName);
    await file.writeAsString(responseBody);
    
    print('数据已保存到文件: $randomFileName');
    
    // 关闭HTTP客户端
    client.close();
    
    return randomFileName;
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

/// 使用示例
void main() async {
  // 示例：获取JSONPlaceholder API的数据
  try {
    final fileName = await fetchNetworkDataAndSave('https://jsonplaceholder.typicode.com/users/1');
    print('成功获取数据并保存到: $fileName');
  } catch (e) {
    print('获取数据失败: $e');
    print('尝试使用替代URL...');
    try {
      // 如果第一个URL失败，尝试另一个
      final fileName = await fetchNetworkDataAndSave('https://httpbin.org/json');
      print('成功获取数据并保存到: $fileName');
    } catch (e2) {
      print('所有URL都失败了: $e2');
    }
  }
}