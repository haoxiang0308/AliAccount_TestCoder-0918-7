import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// Asynchronously fetches data from a network URL and saves it to a randomly named .dart file
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // Create an HTTP client
    final client = HttpClient();
    
    // Make the request
    final request = await client.getUrl(Uri.parse(url));
    final response = await request.close();
    
    // Read the response body
    final responseBody = await response.transform(utf8.decoder).join();
    
    // Close the client
    client.close();
    
    // Generate a random filename
    final random = Random();
    final randomName = 'data_${random.nextInt(1000000)}.dart';
    
    // Create the file and write the data
    final file = File(randomName);
    await file.writeAsString(responseBody);
    
    print('Data successfully fetched from $url and saved to $randomName');
    return randomName;
  } catch (e) {
    print('Error occurred while fetching data: $e');
    rethrow;
  }
}

/// Alternative implementation using http package (requires adding http dependency)
/// This version is more concise but requires adding the http package to pubspec.yaml
Future<String> fetchAndSaveNetworkDataWithHttp(String url) async {
  // This would require adding http: ^1.0.0 to dependencies in pubspec.yaml
  // import 'package:http/http.dart' as http;
  
  // final response = await http.get(Uri.parse(url));
  // if (response.statusCode == 200) {
  //   final random = Random();
  //   final randomName = 'data_${random.nextInt(1000000)}.dart';
  //   final file = File(randomName);
  //   await file.writeAsString(response.body);
  //   print('Data successfully fetched from $url and saved to $randomName');
  //   return randomName;
  // } else {
  //   throw Exception('Failed to load data: ${response.statusCode}');
  // }
  
  // Using the HttpClient implementation instead
  return await fetchAndSaveNetworkData(url);
}

void main() async {
  // Example usage - fetching from a public API
  try {
    // Fetch data from a public JSON API - using a more reliable service
    final fileName = await fetchAndSaveNetworkData('https://api.github.com/users/octocat');
    print('File created: $fileName');
    
    // You can also try with other URLs
    // final fileName2 = await fetchAndSaveNetworkData('https://jsonplaceholder.typicode.com/posts/1');
    // print('Second file created: $fileName2');
  } catch (e) {
    print('Failed to fetch and save data: $e');
  }
}