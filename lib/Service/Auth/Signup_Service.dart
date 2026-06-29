import 'dart:convert';

import 'package:hassontest/Function/Shared/Snack_Bar_Function.dart';
import 'package:http/http.dart' as http;

class SignupService {
  Future<String?> signinService({
    required String email,
    required String password,
  }) async {
    http.Response response = await http.post(
      Uri.parse('http://10.0.2.2:8000/api/register'),
      body: {'email': email, 'password': password},
      headers: {'Accept': 'application/json'},
    );

    Map<String, dynamic> data = jsonDecode(response.body);
    String message = data['message'];
    if (response.statusCode == 201) {
      return message;
    } else if (response.statusCode == 422) {
      customSnackBar(title: 'Warning', message: message);
    }
    return null;
  }
}
