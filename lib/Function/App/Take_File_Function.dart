import 'dart:io';

import 'package:file_picker/file_picker.dart';

Future<void> pickMultipleFiles() async {
  FilePickerResult? result = await FilePicker.platform.pickFiles(
    allowMultiple: true,
    type: FileType.custom,
    allowedExtensions: ['jpg', 'png', 'pdf', 'doc'],
  );

  if (result != null) {
    List<File> files = result.paths.map((path) => File(path!)).toList();

    // ignore: unnecessary_null_comparison
    if (result != null) {
      File file = File(result.files.single.path!);

      print(file.path);
    }

    for (var file in files) {
      print("Choosed this file: ${file.path}");
    }
  } else {
    print("error");
  }
}
