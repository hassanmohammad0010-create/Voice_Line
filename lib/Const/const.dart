import 'package:flutter/material.dart';

const Color constColor = Color(0xff343434);
const Color constWhiteColor = Color(0xffFFFFFF);

const Color constGrayColor = Color(0xffeeefef);
// const Color constGrayColor = Color(0xffD9D9D9);
const String madimiOne = 'MadimiOne';
const String pacifico = 'Pacifico';
const String gabriela = 'Gabriela';
const String abhayaLibre = 'AbhayaLibre';

const String logoImage = 'assets/Image/logo.png';

const String logoWithoutBackImage = 'assets/Image/without.png';

const List<String> typeOfComplaintList = [
  'maintenance',
  'general_complaint',
  'information_request',
  'suggestion',
  'urgent_complaint',
];
const List<String> governmentalEntityList = [
  'ministry_of_health',
  'ministry_of_higher_education',
  'ministry_of_electricity',
  'general_establishment_water_sewerage',
  'syrian_telecom',
  'ministry_of_transport',
  'municipalities',
  'general_establishment_housing',
  'ministry_of_local_administration_environment',
  'ministry_of_interior_civil_defense',
  'ministry_of_social_affairs_labor',
  'ministry_of_justice',
  'ministry_of_finance_tax_authority',
  'ministry_of_internal_trade_consumer_protection',
  'ministry_of_agriculture_agrarian_reform',
  'ministry_of_tourism',
  'prime_minister_office',
];
const List<String> locationList = [
  'damascus',
  'rural_damascus',
  'aleppo',
  'homs',
  'hama',
  'idlib',
  'latakia',
  'tartous',
  'deir_ezzor',
  'hasakah',
  'raqqa',
  'as_suwayda',
  'quneitra',
  'daraa',
];
String token = 'token';
ThemeData lightTheme = ThemeData(
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xff343434), // كما هو عندك
    foregroundColor: Colors.white, // لون الأيقونات والنص (الأبيض)
  ),
  scaffoldBackgroundColor: constWhiteColor,
  primaryColor: constColor,
  cardColor: constGrayColor,
  textTheme: TextTheme(bodyMedium: TextStyle(color: constColor)),
);
// خلفية داكنة (بدلاً من اللون الفاتح أو الأبيض)
const Color darkBackgroundColor = Color(
  0xff121212,
); // رمادي داكن شائع في Material Design

// نصوص أو عناصر بيضاء/فاتحة (بدلاً من الرمادي الداكن)
const Color darkTextColor = Color(0xffffffff); // أبيض نقي أو شبه نقي

// سطوح أو بطاقات رمادية فاتحة قليلاً عن الخلفية (بدلاً من الرمادي الفاتح جدًّا)
const Color darkSurfaceColor = Color(0xff1e1e1e); //
ThemeData darkTheme = ThemeData(
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xff1e1e1e), // لون داكن منسجم مع Dark Mode
    foregroundColor: Colors.white, // يبقى أبيض للوضوح
  ),
  scaffoldBackgroundColor: darkBackgroundColor,
  primaryColor: darkTextColor,
  cardColor: darkSurfaceColor,

  textTheme: TextTheme(bodyMedium: TextStyle(color: darkTextColor)),
);
