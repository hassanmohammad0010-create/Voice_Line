import 'package:get/get.dart';
import 'package:hassontest/Model/Complaint_Model.dart';
import 'package:hassontest/Service/App/Get_My_Complaints_Service.dart';

class GetMyArchiveController extends GetxController {
  List<ComplaintModel?>? archiveList;
  @override
  void onInit() async {
    // TODO: implement onInit
    archiveList = await GetMyComplaintsService().getMyComplaintsService();
    super.onInit();
    update();
  }

  upDate() async {
    archiveList = await GetMyComplaintsService().getMyComplaintsService();
    update();
  }
}
