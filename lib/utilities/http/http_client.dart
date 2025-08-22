import 'dart:convert';

import 'package:http/http.dart' as http;

class THttpClient {
  static const String _baseurl = 'https://your-api-base-url.com';

  //helper method to make get request
  static Future<Map<String, dynamic>> get(String endpoint) async {
    final http.Response response = await http.get(
      Uri.parse('$_baseurl/$endpoint'),
    );
    return _handleResponse(response);
  }

  //helper method to make a post Request
  static Future<Map<String, dynamic>> post(
    String endpoint,
    dynamic data,
  ) async {
    final Response = await http.post(
      Uri.parse('$_baseurl/$endpoint'),
      headers: {'content-Type': 'application/json'},
      body: json.encode(data),
    );
    return _handleResponse(Response);
  }

  //helper method to make puttttttttt requestttttttt
  static Future<Map<String, dynamic>> put(String endpoint, dynamic data) async {
    final Response = await http.put(
      Uri.parse('$_baseurl/$endpoint'),
      headers: {'content-type': 'application/json'},
      body: json.encode(data),
    );
    return _handleResponse(Response);
  }

  static Map<String, dynamic> _handleResponse(http.Response response) {
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('failed to load data:${response.statusCode}');
    }
  }
}
