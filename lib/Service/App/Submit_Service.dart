import 'dart:io';
import 'package:get/get.dart';
import 'package:hassontest/Function/Shared/Snack_Bar_Function.dart';
import 'package:hassontest/main.dart';
import 'package:http/http.dart' as http;

class SubmitService {
  Future<void> submitComplaint({
    required List<File> selectedAttachments,
    required String complaintType,
    required String authority,
    required String location,
    required String description,
  }) async {
    final request = http.MultipartRequest(
      'POST',
      Uri.parse('http://10.0.2.2:8000/api/complaints'),
    );

    request.headers.addAll({
      'Accept': 'application/json',

      'Authorization': 'Bearer ${tokenSharedPreferences!.getString('token')}',
    });

    request.fields['complaint_type'] = complaintType;
    request.fields['authority'] = authority;
    request.fields['location'] = location;
    request.fields['description'] = description;

    final multipartFiles = await Future.wait(
      selectedAttachments.map((file) async {
        return http.MultipartFile.fromPath(
          'attachments []',
          file.path,
          filename: file.path.split('/').last,
        );
      }),
    );

    request.files.addAll(multipartFiles);

    try {
      final response = await request.send();

      if (response.statusCode == 200 || response.statusCode == 201) {
        Get.back();
        customSnackBar(
          title: 'Submit Success',
          message: 'The complaint has been sent successfully',
        );
      } else {
        customSnackBar(
          title: 'Transmission failure',
          message: 'An error occurred. Please try again later.',
        );
      }
    } catch (e) {
      customSnackBar(title: 'Warning', message: e.toString());
    }
  }
}
