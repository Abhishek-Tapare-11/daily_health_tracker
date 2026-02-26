import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class ApiService extends GetxService {
 Future<List<dynamic>> fetchActivityLogs(int page, {int limit = 10}) async {
  try {
    final url = Uri.parse(
      'https://jsonplaceholder.typicode.com/posts?_page=$page&_limit=$limit',
    );

    final response = await http.get(
      url,
      headers: {
        'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36',
        'Accept': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      return json.decode(response.body) as List<dynamic>;
    } else {
      throw Exception('Failed to load logs: ${response.statusCode} - ${response.body}');
    }
  } catch (e) {
    Get.snackbar('Error', 'Failed to fetch activity logs: $e');
    print('API Error details: $e');
    return [];
  }
}
}