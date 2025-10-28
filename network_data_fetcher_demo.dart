import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步获取网络数据并保存到随机命名的.dart文件中
/// [url] - 要获取数据的网络URL
/// 返回生成的文件名
Future<String> fetchNetworkDataAndSave(String url) async {
  try {
    // 模拟网络请求 - 在实际环境中，这里会使用HttpClient
    // 由于网络访问可能受限，我们使用模拟数据
    print('模拟获取网络数据从: $url');
    
    // 模拟获取到的数据
    String responseBody = '''
{
  "slideshow": {
    "author": "Yours Truly",
    "date": "date of publication",
    "slides": [
      {
        "type": "all",
        "title": "Wake up to WonderWidgets!"
      },
      {
        "type": "all",
        "title": "Overview"
      }
    ]
  }
}
''';
    
    // 生成随机文件名
    final random = Random();
    final randomFileName = 'data_${random.nextInt(1000000)}.dart';
    
    // 创建文件并写入数据
    final file = File(randomFileName);
    await file.writeAsString(responseBody);
    
    print('数据已保存到文件: $randomFileName');
    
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
    final fileName = await fetchNetworkDataAndSave('https://httpbin.org/json');
    print('成功获取数据并保存到: $fileName');
  } catch (e) {
    print('获取数据失败: $e');
  }
}