import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;

class Api {
  static Future<void> signUp(
    String name,
    String email,
    String password,
    String uid,
  ) async {
    final url = Uri.parse('http://10.0.2.2:3000/signup');

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'name': name,
        'email': email,
        'password': password,
        'firebase_uid': uid,
      }),
    );

    if (response.statusCode == 200) {
      debugPrint('Success: ${response.body}');
    } else {
      debugPrint('Error: ${response.statusCode} ${response.body}');
    }
  }

  static Future<Map<dynamic, dynamic>> signIn(String email) async {
    final url = Uri.parse('http://10.0.2.2:3000/signin');
    debugPrint("EMAIL_USER: $email");

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email}),
    );

    if (response.statusCode == 200) {
      debugPrint('Success: ${response.body}');
      return jsonDecode(response.body);
    } else {
      debugPrint('Error: ${response.statusCode} ${response.body}');
      return {};
    }
  }

  static Future<String> updateUser(String email, String phone) async {
    final url = Uri.parse('http://10.0.2.2:3000/update-user');

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'phone': phone}),
    );

    final body = jsonDecode(response.body);

    if (response.statusCode == 200) {
      return body['msg'];
    } else {
      throw body['msg'] ?? 'Something went wrong';
    }
  }
}
