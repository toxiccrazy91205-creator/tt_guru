import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'package:flutter/foundation.dart';

class ApiHelper {
  static String get baseUrl {
    if (kIsWeb) {
      return "http://127.0.0.1:8000/api/v1";
    }
    return "http://10.0.2.2:8000/api/v1";
  }

  static Future<Map<String, String>> _getHeaders() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('jwt_token');
    
    Map<String, String> headers = {
      "Content-Type": "application/json",
    };
    
    if (token != null) {
      headers["Authorization"] = "Bearer $token";
    }
    
    return headers;
  }

  static Future<http.Response> post(String endpoint, Map<String, dynamic> body) async {
    final headers = await _getHeaders();
    final uri = Uri.parse("$baseUrl/$endpoint");
    
    return await http.post(
      uri,
      headers: headers,
      body: jsonEncode(body),
    );
  }

  static Future<http.Response> get(String endpoint) async {
    final headers = await _getHeaders();
    final uri = Uri.parse("$baseUrl/$endpoint");
    
    return await http.get(
      uri,
      headers: headers,
    );
  }
}
