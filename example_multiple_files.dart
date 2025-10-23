import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// Generates a random string for file naming
String generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  String randomString = '';
  
  for (int i = 0; i < 10; i++) {
    randomString += chars[random.nextInt(chars.length)];
  }
  
  return '${randomString}.dart';
}

/// Asynchronously fetches data from a URL and saves it to a randomly named .dart file
Future<void> fetchAndSaveData(String url, String directory) async {
  try {
    print('Fetching data from: $url');
    
    // Make the HTTP request with headers to avoid 403 errors
    final response = await http.get(
      Uri.parse(url),
      headers: {
        'User-Agent': 'Dart Network Data Saver',
        'Accept': 'application/json',
      },
    );
    
    if (response.statusCode == 200) {
      // Generate a random filename
      String fileName = generateRandomFileName();
      String filePath = '$directory/$fileName';
      
      // Write the response body to the file
      File file = File(filePath);
      await file.writeAsString(response.body);
      
      print('Data successfully saved to: $filePath');
    } else {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
  } catch (e) {
    print('Error occurred: $e');
    rethrow;
  }
}

void main() async {
  // Create directory for saving files if it doesn't exist
  String saveDirectory = '/workspace/fetched_data';
  Directory(saveDirectory).createSync(recursive: true);
  
  // List of different URLs to fetch data from
  List<String> urls = [
    'https://httpbin.org/json',
    'https://httpbin.org/headers',
    'https://httpbin.org/user-agent',
  ];
  
  print('Starting to fetch data from multiple URLs...');
  
  for (String url in urls) {
    try {
      await fetchAndSaveData(url, saveDirectory);
    } catch (e) {
      print('Failed to fetch from $url: $e');
    }
  }
  
  print('Process completed successfully!');
  
  // List all files in the directory
  Directory dir = Directory(saveDirectory);
  List<FileSystemEntity> files = dir.listSync();
  print('\nFiles created:');
  for (FileSystemEntity file in files) {
    if (file.path.endsWith('.dart')) {
      print('  - ${file.path.split('/').last}');
    }
  }
}