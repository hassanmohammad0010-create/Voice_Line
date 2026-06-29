import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hassontest/Const/const.dart';
import 'package:hassontest/Controller/App/Get_My_Archive_Controller.dart';
import 'package:hassontest/Controller/Shared/Loding_Controller.dart';
import 'package:hassontest/View/Widget/App/Custom_Archive_Container.dart';

// ignore: must_be_immutable
class ArchivePage extends StatelessWidget {
  ArchivePage({super.key});
  final String pageName = '/ArchivePage';
  GetMyArchiveController getMyArchiveController = Get.put(
    GetMyArchiveController(),
  );
  LoadingIndcatorController loadingIndcatorController = Get.put(
    LoadingIndcatorController(),
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: GetBuilder<GetMyArchiveController>(
        builder: (controller) {
          controller.update();
          return controller.archiveList != null &&
                  controller.archiveList!.isNotEmpty
              ? ListView.builder(
                  itemCount: controller.archiveList!.length,
                  itemBuilder: (context, index) {
                    return CustomArchiveContainer(
                      complaintModel: controller.archiveList![index]!,
                      typeOfComplaint:
                          controller.archiveList![index]!.typeOfComplaint,
                      governmentalEntity:
                          controller.archiveList![index]!.authority,
                      state: controller.archiveList![index]!.status,
                      numberOfComplint: controller.archiveList![index]!.id,
                    );
                  },
                )
              : Column(
                  children: [
                    Image.asset('assets/Image/Auth_Image/Archive.png'),
                    Text(
                      'Ooops\n There are no records to display.'.tr,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: constColor,
                        fontFamily: pacifico,
                        fontSize: 32,
                      ),
                    ),
                  ],
                );
        },
      ),
    );
  }
}
