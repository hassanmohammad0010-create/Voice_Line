import 'dart:convert';

import 'package:hassontest/Const/const.dart';
import 'package:hassontest/Function/Shared/Snack_Bar_Function.dart';
import 'package:hassontest/main.dart';

import 'package:http/http.dart' as http;

class EmailVerifyService {
  Future<String?> emailVerifyService({
    required String email,
    required String otbCode,
  }) async {
    http.Response response = await http.post(
      Uri.parse('http://10.0.2.2:8000/api/verify-otp'),
      body: {'email': email, 'otp_code': otbCode},
      headers: {'Accept': 'application/json'},
    );
    if (response.statusCode == 200) {
      Map<String, dynamic> data = jsonDecode(response.body);
      customSnackBar(
        title: 'The code is correct',
        message: 'You have been logged in successfully',
      );
      tokenSharedPreferences!.setString(token, data['token']);
      return data['message'];
    } else if (response.statusCode == 404) {
      customSnackBar(title: 'Warning', message: 'Email Not Found');
      return null;
    } else if (response.statusCode == 400) {
      customSnackBar(
        title: 'Warning',
        message: 'The code is incorrect. Please try again.',
      );
      return null;
    }
    return null;
  }
}
