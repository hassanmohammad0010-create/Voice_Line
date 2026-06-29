import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

class PickFilesController extends GetxController {
  List<File> selectedAttachments = [];
  pickFiles() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.any,
      allowMultiple: true,
    );

    if (result != null && result.files.isNotEmpty) {
      selectedAttachments = result.files
          .map((file) => File(file.path!))
          .toList();

      update();
      // return result.files.map((file) => File(file.path!)).toList();
    }

    update();
  }

  clearFile() {
    selectedAttachments.clear();
    update();
  }
}
