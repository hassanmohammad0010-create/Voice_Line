import 'dart:convert';

import 'package:hassontest/Function/Shared/Snack_Bar_Function.dart';
import 'package:hassontest/Model/Complaint_Model.dart';
import 'package:hassontest/main.dart';
import 'package:http/http.dart' as http;

class GetMyComplaintsService {
  Future<List<ComplaintModel>?> getMyComplaintsService() async {
    http.Response response = await http.get(
      Uri.parse('http://10.0.2.2:8000/api/my-complaints'),

      headers: {
        'Accept': 'application/json',

        // 'Authorization':
        //     'Bearer 4|gabTqWPVL3CJT39sseLgzM0SdvmdAguHx7eW2RgJ5fdd4773',
        'Authorization': 'Bearer ${tokenSharedPreferences!.getString('token')}',
      },
    );

    Map<String, dynamic> data = jsonDecode(response.body);
    if (response.statusCode == 200) {
      List<dynamic> list = data['data'];
      List<ComplaintModel> complaintList = [];

      for (int i = 0; i < list.length; i++) {
        complaintList.add(ComplaintModel.fromJson(list[i]));
      }
      return complaintList;
    } else {
      customSnackBar(
        title: 'Warning',
        message: 'We are sorry for you.There is an error on server',
      );
      return null;
    }
  }
}
