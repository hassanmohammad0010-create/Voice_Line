import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:hassontest/Function/Shared/Snack_Bar_Function.dart';
import 'package:hassontest/main.dart';
import 'package:http/http.dart' as http;

class UPDateComplaintService {
  upDateComplaint({required String description, required int id}) async {
    http.Response response = await http.post(
      Uri.parse('http://10.0.2.2:8000/api/update/complaint/$id'),
      body: {'description': description},
      headers: {
        'Accept': 'application/json',

        'Authorization': 'Bearer ${tokenSharedPreferences!.getString('token')}',
      },
    );
    print('object');
    print(response.statusCode);
    if (response.statusCode == 200) {
      Get.back();
      customSnackBar(
        title: 'UPdated Success',
        message: 'The complaint has been successfully updated',
      );
    } else {
      customSnackBar(
        title: 'UPdated Failed',
        message: 'An error occurred. Please try again.',
      );
    }
  }
}
