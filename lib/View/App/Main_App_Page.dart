import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';

import 'package:hassontest/Const/const.dart';
import 'package:hassontest/Function/App/ShowModelBottomSheet.dart';
import 'package:hassontest/View/App/Archive_Page.dart';
import 'package:hassontest/View/App/Notifications_Page.dart';
import 'package:hassontest/View/Widget/App/Custom_Drawer.dart';

class MainAppPage extends StatelessWidget {
  const MainAppPage({super.key});
  final String pageName = '/MainAppPage';
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            showModelBottomSheet(context);
          },
          backgroundColor: constColor,

          child: Icon(Icons.add, color: Colors.white),
        ),

        backgroundColor: constGrayColor,
        appBar: AppBar(
          elevation: 10,
          shadowColor: Colors.black,
          foregroundColor: Colors.white,
          surfaceTintColor: constColor,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                "VoiceLine",
                style: TextStyle(
                  fontFamily: pacifico,
                  fontSize: 32,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          // backgroundColor: constColor,
          bottom: TabBar(
            dividerColor: Theme.of(context).cardColor,
            indicatorColor: Theme.of(context).cardColor,
            tabs: [
              Tab(
                icon: const Icon(Icons.home, color: Colors.white),

                child: Text('Home'.tr, style: TextStyle(color: Colors.white)),
              ),

              Tab(
                icon: const Icon(Icons.notifications, color: Colors.white),
                child: Text(
                  'Notifications'.tr,
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
        drawer: CustomDrawer(),
        body: TabBarView(children: [ArchivePage(), NotificationsPage()]),
      ),
    );
  }
}
