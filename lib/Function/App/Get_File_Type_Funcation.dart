// ignore: file_names
String getFileType({required String url}) {
  final lowerUrl = url.toLowerCase();
  if (lowerUrl.endsWith('.pdf')) {
    return "P";
  } else {
    return "I";
  }
}
