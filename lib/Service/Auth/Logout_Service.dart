import 'dart:convert';

import 'package:hassontest/Function/Shared/Snack_Bar_Function.dart';
import 'package:hassontest/main.dart';
import 'package:http/http.dart' as http;

class LogoutService {
  Future<String?> logout() async {
    http.Response response = await http.post(
      Uri.parse('http://10.0.2.2:8000/api/logout'),
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer ${tokenSharedPreferences!.getString('token')}',
      },
    );

    Map<String, dynamic> data = jsonDecode(response.body);
    if (response.statusCode == 200) {
      customSnackBar(title: 'Logout Success', message: data['message']);
      return data['message'];
    } else {
      customSnackBar(title: 'Warning', message: data['message']);
      return null;
    }
  }
}
