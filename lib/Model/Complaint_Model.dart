class ComplaintModel {
  String typeOfComplaint;
  String authority;
  String location;
  int id;
  String description;
  String status;

  String? attechments;
  String created;
  String updated;
  ComplaintModel({
    required this.typeOfComplaint,
    required this.id,
    required this.authority,
    required this.location,
    required this.description,
    required this.status,

    this.attechments,
    required this.created,
    required this.updated,
  });
  factory ComplaintModel.fromJson(jsonData) {
    return ComplaintModel(
      typeOfComplaint: jsonData['complaint_type'],
      authority: jsonData['authority'],
      description: jsonData['description'],
      id: jsonData['id'],

      location: jsonData['location'],
      status: jsonData['status'],
      attechments: jsonData['attachments'],
      created: jsonData['created_at'],
      updated: jsonData['updated_at'],
    );
  }
}
