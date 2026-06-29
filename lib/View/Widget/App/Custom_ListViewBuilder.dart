import 'dart:io';

import 'package:flutter/material.dart';

import 'package:hassontest/Function/App/Get_File_Type_Funcation.dart';

import 'package:hassontest/View/Widget/App/Custom_Container.dart';

// ignore: must_be_immutable
class CustomListViewBuilder extends StatelessWidget {
  CustomListViewBuilder({
    super.key,
    required this.addButtomOnTap,
    required this.containerOnTap,
    required this.files,
  });
  VoidCallback addButtomOnTap;
  VoidCallback containerOnTap;
  List<File> files;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: addButtomOnTap,
          child: CustomContainer(
            child: Icon(Icons.add, color: Colors.white, size: 32),
          ),
        ),
        Visibility(
          visible: files.isEmpty ? false : true,
          child: Container(
            height: 100,
            width: 325,

            alignment: Alignment.centerLeft,
            child: ListView.builder(
              itemCount: files.length,
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: getFileType(url: files[index].path) == "I"
                      ? () {}
                      : () {
                          // Get.to(
                          // PdfViewerPage(
                          //   pdfUrl:
                          //       'http://10.0.2.2:8000/${files[index].path}',
                          // ),
                          // );
                        },
                  child: CustomContainer(
                    child: getFileType(url: files[index].path) == "I"
                        ? Image.network(
                            'http://10.0.2.2:8000/${files[index].path}',
                          )
                        : Image.asset('assets/Image/pdf.png'),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
