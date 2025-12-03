import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';

class ApiClient {
  static const baseUrl = 'https://jsonplaceholder.typicode.com';

  final http.Client client;

  ApiClient({http.Client? client}) : client = client ?? http.Client();

  Future<Response> get(Uri uri) async {
    return await client.get(uri, headers: {"Content-Type": "application/json", "Accept": "application/json"});
  }

  Future<List<dynamic>> getList(String path, {Map<String, String>? params}) async {
    final uri = Uri.parse('$baseUrl$path').replace(queryParameters: params);
    final response = await get(uri);

    if (response.statusCode == 200) {
      if (!(response.headers['content-type'] ?? '').contains('application/json')) {
        throw Exception('Server did not return JSON. Body starts with: ${response.body.substring(0, 50)}');
      }

      final decoded = jsonDecode(response.body);
      if (decoded is List) {
        return decoded;
      } else {
        throw Exception('Expected a JSON List but got ${decoded.runtimeType}');
      }
    } else {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
  }

  Future<Map<String, dynamic>> getOne(String path) async {
    final uri = Uri.parse('$baseUrl$path');
    final response = await get(uri);
    if (response.statusCode == 200) {
      return jsonDecode(response.body) as Map<String, dynamic>;
    } else {
      throw Exception('Failed to load data');
    }
  }
}
