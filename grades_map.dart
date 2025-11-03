import 'dart:io';
import 'dart:math';

void main() async {
  // Create a map to store grades
  Map<String, double> grades = {
    'Mathematics': 85.5,
    'Science': 92.0,
    'English': 78.5,
    'History': 88.0,
    'Art': 95.5,
  };

  // Generate a random file name
  String randomFileName = generateRandomFileName();
  
  // Convert the map to a string representation
  String content = 'Grades Map:\n';
  grades.forEach((subject, grade) {
    content += '$subject: $grade\n';
  });

  // Write the content to the file
  File file = File('/workspace/$randomFileName.txt');
  await file.writeAsString(content);
  
  print('Grades map saved to file: $randomFileName.txt');
  print('Content:');
  print(content);
}

String generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  String randomString = '';
  
  // Generate a random string of 10 characters
  for (int i = 0; i < 10; i++) {
    randomString += chars[random.nextInt(chars.length)];
  }
  
  return randomString;
}