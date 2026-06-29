import 'dart:convert';

import 'package:hassontest/Function/Shared/Snack_Bar_Function.dart';
import 'package:hassontest/main.dart';
import 'package:http/http.dart' as http;

class SubmitComplaintService {
  submitComplaintService({
    required String complaintType,
    required String authority,
    required String location,
    required String description,
  }) async {
    http.Response response = await http.post(
      Uri.parse('http://10.0.2.2:8000/api/complaints'),
      body: {
        'complaint_type': complaintType,
        'authority': authority,
        'location': location,
        'description': description,
        'attachments': '',
      },
      headers: {
        'Accept': 'application/json',
        // 'Authorization':
        // 'Bearer 1|GA15ZzRjDZnwHzYEwhX3egqkPlYq6H4uOBAvBQsja8ff30d4',
        'Authorization': 'Bearer ${tokenSharedPreferences!.getString('token')}',
      },
    );
    print(response.statusCode);
    Map<String, dynamic> data = jsonDecode(response.body);
    if (response.statusCode == 201) {
      customSnackBar(title: 'Submit successfully', message: data['message']);
    } else {
      customSnackBar(title: 'Warning', message: data['message'], duration: 10);
    }
  }
}
