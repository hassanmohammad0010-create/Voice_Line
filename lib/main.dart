import 'package:hassontest/Const/const.dart';
import 'package:hassontest/Locale/Locale.dart';
import 'package:hassontest/Locale/Locale_Controller.dart';
import 'package:hassontest/View/Auth/Reception_Page.dart';
import 'package:hassontest/View/Auth/Splash_Page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:hassontest/View/App/Archive_Page.dart';
import 'package:hassontest/View/App/Complaint_Information_Display_Page.dart';
import 'package:hassontest/View/App/Submit_Complaints_Page.dart';
import 'package:hassontest/View/App/Main_App_Page.dart';
import 'package:hassontest/View/App/Notifications_Page.dart';
import 'package:hassontest/View/Auth/Email_Verify_Code_Page.dart';
import 'package:hassontest/View/Auth/On_Bording/Custom_Page_View.dart';
import 'package:hassontest/View/Auth/Sign_In_Page.dart';
import 'package:hassontest/View/Auth/Sign_Up_With_Phone_Page.dart';
import 'package:hassontest/View/Auth/Sign_Up_with_Email_Page.dart';
import 'package:shared_preferences/shared_preferences.dart';

SharedPreferences? tokenSharedPreferences;
SharedPreferences? localeSharedPreferences;
void main() async {
  WidgetsFlutterBinding();
  tokenSharedPreferences = await SharedPreferences.getInstance();
  localeSharedPreferences = await SharedPreferences.getInstance();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    MyLocaleController controller = Get.put(MyLocaleController());
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      locale: controller.initLocale,
      // locale: Locale('ar'),
      theme: lightTheme, // السمة الفاتحة
      darkTheme: darkTheme, // السمة الداكنة ← يجب تحديدها هنا
      // themeMode: ThemeMode.dark,
      translations: MyLocale(),
      getPages: [
        GetPage(name: SplashViewPage().pageName, page: () => SplashViewPage()),
        GetPage(
          name: ReceptionPage().pageName,
          page: () => ReceptionPage(),
          // middlewares: [AuthMaddleware()],
        ),
        GetPage(name: SigninPage().pageName, page: () => SigninPage()),
        GetPage(
          name: SignupWithEmailPage().pageName,
          page: () => SignupWithEmailPage(),
        ),
        GetPage(
          name: SignupWithPhonePage().pageName,
          page: () => SignupWithPhonePage(),
        ),
        GetPage(
          name: EmailVerifyCodePage().pageName,
          page: () => EmailVerifyCodePage(),
        ),
        GetPage(name: MainAppPage().pageName, page: () => MainAppPage()),
        GetPage(name: CustomPageView().pageName, page: () => CustomPageView()),
        GetPage(
          name: NotificationsPage().pageName,
          page: () => NotificationsPage(),
        ),
        GetPage(name: ArchivePage().pageName, page: () => ArchivePage()),
        GetPage(
          name: SubmitComplaintsPage().pageName,
          page: () => SubmitComplaintsPage(),
        ),
        GetPage(
          name: ComplaintInformationDisplayPage().pageName,
          page: () => ComplaintInformationDisplayPage(),
        ),
      ],
      initialRoute: SplashViewPage().pageName,
      // home: HassanTesting(),
    );
  }
}
