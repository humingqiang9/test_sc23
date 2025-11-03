import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步获取网络数据并保存到随机命名的.dart文件中
/// 
/// [url] - 要获取数据的URL
/// [directory] - 保存文件的目录，默认为当前目录
/// 返回生成的文件路径
Future<String> fetchAndSaveNetworkData(String url, {String directory = '.'}) async {
  try {
    // 导入http包（需要在pubspec.yaml中添加依赖）
    // 这里我们使用Dart内置的HttpClient来模拟网络请求
    HttpClient client = HttpClient();
    HttpClientRequest request = await client.getUrl(Uri.parse(url));
    HttpClientResponse response = await request.close();

    if (response.statusCode != 200) {
      throw Exception('Failed to fetch data. Status code: ${response.statusCode}');
    }

    // 读取响应数据
    String responseBody = await response.transform(utf8.decoder).join();
    client.close();

    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    String filePath = '$directory/$randomFileName.dart';

    // 将数据写入文件
    File file = File(filePath);
    await file.writeAsString(responseBody);

    print('Data successfully saved to: $filePath');
    return filePath;
  } catch (e) {
    print('Error occurred while fetching or saving data: $e');
    rethrow;
  }
}

/// 使用dart:io的HttpClient获取网络数据并保存
/// 这个版本使用Dart标准库，无需额外依赖
Future<String> fetchAndSaveNetworkDataWithDartIO(String url, {String directory = '.'}) async {
  try {
    HttpClient client = HttpClient();
    HttpClientRequest request = await client.getUrl(Uri.parse(url));
    HttpClientResponse response = await request.close();

    if (response.statusCode != 200) {
      throw Exception('Failed to fetch data. Status code: ${response.statusCode}');
    }

    // 读取响应数据
    String responseBody = await response.transform(utf8.decoder).join();
    client.close();

    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    String filePath = '$directory/$randomFileName.dart';

    // 将数据写入文件
    File file = File(filePath);
    await file.writeAsString(responseBody);

    print('Data successfully saved to: $filePath');
    return filePath;
  } catch (e) {
    print('Error occurred while fetching or saving data: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  StringBuffer buffer = StringBuffer();

  // 生成8-12个字符的随机名称
  int length = 8 + random.nextInt(5);
  for (int i = 0; i < length; i++) {
    buffer.write(chars[random.nextInt(chars.length)]);
  }

  return buffer.toString();
}

/// 示例使用方法
void main() async {
  // 示例：获取JSONPlaceholder API的数据并保存
  try {
    String url = 'https://jsonplaceholder.typicode.com/posts/1';
    String savedFilePath = await fetchAndSaveNetworkDataWithDartIO(url);
    print('File saved at: $savedFilePath');
  } catch (e) {
    print('Failed to fetch and save data: $e');
  }
}

// 如果您想使用http包（需要在pubspec.yaml中添加依赖），请使用以下代码：
/*
import 'package:http/http.dart' as http;

/// 使用http包获取网络数据（需要添加http依赖）
Future<String> fetchAndSaveNetworkDataWithHttpPackage(String url, {String directory = '.'}) async {
  try {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode != 200) {
      throw Exception('Failed to fetch data. Status code: ${response.statusCode}');
    }

    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    String filePath = '$directory/$randomFileName.dart';

    // 将数据写入文件
    File file = File(filePath);
    await file.writeAsString(response.body);

    print('Data successfully saved to: $filePath');
    return filePath;
  } catch (e) {
    print('Error occurred while fetching or saving data: $e');
    rethrow;
  }
}
*/