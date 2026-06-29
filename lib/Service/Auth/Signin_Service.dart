import 'dart:convert';

import 'package:hassontest/Const/const.dart';
import 'package:hassontest/Function/Shared/Snack_Bar_Function.dart';
import 'package:hassontest/main.dart';
import 'package:http/http.dart' as http;

class SigninService {
  Future<String?> signinService({
    required String email,
    required String password,
  }) async {
    http.Response response = await http.post(
      Uri.parse('http://10.0.2.2:8000/api/login'),
      body: {'email': email, 'password': password},
      headers: {'Accept': 'application/json'},
    );
    Map<String, dynamic> data = jsonDecode(response.body);
    if (response.statusCode == 200) {
      customSnackBar(
        title: 'Welcome back',
        message: 'We are happy you are back ',
      );
      tokenSharedPreferences!.setString(token, data['token']);
      return data['message'];
    } else {
      customSnackBar(title: 'Warning', message: data['message']);
      return null;
    }
  }
}
