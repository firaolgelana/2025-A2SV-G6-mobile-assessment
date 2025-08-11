import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiClientHelper {
  final http.Client client;
  // Map<String, String> get _headers => {'Content-type': 'application/json'};
  Map<String, String> _headers({String? token}) {
    final headers = {'Content-type': 'application/json'};
    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }
    return headers;
  }

  ApiClientHelper(this.client);

  Future<http.Response> get(String url, {String? token}) {
    return client.get(headers: _headers(token: token), Uri.parse(url));
  }

  Future<http.Response> post(String url, Map<String, dynamic> body, {String? token}) {
    return client.post(
      headers: _headers(token: token),
      body: json.encode(body),
      Uri.parse(url),
    );
  }

  Future<http.Response> put(String url, Map<String, dynamic> body, {String? token}) {
    return client.put(
      headers: _headers(token: token),
      body: json.encode(body),
      Uri.parse(url),
    );
  }

  Future<http.Response> delete(String url, {String? token}) {
    return client.delete(headers: _headers(token: token), Uri.parse(url));
  }
}
