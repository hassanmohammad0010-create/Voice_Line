import 'package:flutter/material.dart';
import 'package:hassontest/Const/const.dart';
import 'package:hassontest/View/Widget/App/Custom_Notification_Container.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});
  final String pageName = '/NotificationsPage';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: constGrayColor,
      body: ListView.builder(
        itemCount: 8,
        itemBuilder: (context, index) {
          return CustomNotificationContainer(
            complaintNumber: 'complaintNumber',
            stageName: 'processing',
          );
        },
      ),
    );
  }
}
