# 📱 Citizen Complaint & Feedback App | تطبيق تقديم ومتابعة الشكاوى الحكومية

[![Flutter Version](https://img.shields.io/badge/Flutter-%5E3.9.2-blue.svg?logo=flutter)](https://flutter.dev)
[![Dart Version](https://img.shields.io/badge/Dart-%5E3.0-blue.svg?logo=dart)](https://dart.dev)
[![GetX State Management](https://img.shields.io/badge/State_Management-GetX-purple.svg)](https://pub.dev/packages/get)
[![Localization](https://img.shields.io/badge/Language-AR%20%7C%20EN-green.svg)](#localization)
[![Theme Mode](https://img.shields.io/badge/Theme-Light%20%2F%20Dark-orange.svg)](#theme-&-styling)

---

### [English Description](#english-version) • [الوصف باللغة العربية](#الوصف-باللغة-العربية)

---

## English Version

A modern, high-performance Flutter mobile application designed to bridge the gap between citizens and governmental entities. The application allows users to easily report issues, submit official complaints, and request maintenance or information with support for file attachments (images, PDFs) and real-time status tracking.

### 🌟 Key Features
- **🔑 Secure Authentication**: Supports Sign-In, Sign-Up via Email, Sign-Up via Phone, and Email verification (OTP verification).
- **📝 Dynamic Complaint Filing**:
  - Categorized complaint types (Maintenance, Suggestion, Urgent, Information Request, General Complaint).
  - Target governmental entity selection (e.g., Ministries of Health, Electricity, Telecom, Municipalities).
  - Location/Governorate routing (Damascus, Aleppo, Homs, Latakia, etc.).
  - File attachments (Upload PDFs, photos, and documents using image & file pickers).
- **📂 Complaint Archive & Tracking**: Follow up on complaint status (`new`, `in_progress`, `resolved`, `rejected`) in real-time.
- **🌐 Localization**: Full translation and RTL layout support (Arabic & English).
- **🌗 Theme Modes**: Seamless toggle between Light and Dark mode.
- **⚡ Reactive Architecture**: Clean state and route management powered by GetX.

---

## الوصف باللغة العربية

تطبيق هاتف محمول حديث وعالي الأداء مبني باستخدام إطار العمل **Flutter**، يهدف إلى تسهيل التواصل بين المواطنين والجهات الحكومية والخدمية. يتيح التطبيق للمستخدمين تقديم الشكاوى، طلبات الصيانة، وطلبات الاستعلام بسهولة مع إمكانية إرفاق الملفات والمستندات (الصور، ملفات PDF) ومتابعة حالة الطلبات بشكل مباشر وتفاعلي.

### 🌟 المميزات الرئيسية
- **🔑 مصادقة آمنة**: تسجيل الدخول، إنشاء حساب بالبريد الإلكتروني، إنشاء حساب برقم الهاتف، وتفعيل الحساب عبر رمز التحقق (OTP).
- **📝 تقديم الشكاوى تفاعلياً**:
  - تصنيف نوع الشكوى (صيانة، اقتراح، شكوى عاجلة، طلب معلومات، شكوى عامة).
  - اختيار الجهة الحكومية المستهدفة (وزارة الصحة، الكهرباء، الاتصالات، البلديات، إلخ).
  - تحديد المحافظة/الموقع (دمشق، حلب، حمص، اللاذقية، إلخ).
  - إرفاق الملفات (دعم رفع الصور والملفات الثبوتية بصيغة PDF).
- **📂 أرشيف ومتابعة الشكاوى**: عرض أرشيف الشكاوى ومتابعة حالتها (`جديد`، `قيد المعالجة`، `تمت`، `مرفوضة`) بشفافية تامة.
- **🌐 دعم ثنائي اللغة**: ترجمة كاملة ودعم اتجاه النصوص RTL (العربية والإنجليزية).
- **🌗 الوضع المظلم والفاتح**: تحويل سلس للسمات (Light / Dark Mode) لراحة العين.
- **⚡ بنية برمجية تفاعلية**: إدارة تفاعلية بالكامل للحالة والمسارات باستخدام GetX.

---

## 🛠️ Tech Stack & Packages | التقنيات والمكتبات المستخدمة

- **Framework**: [Flutter](https://flutter.dev) (iOS / Android)
- **State Management & Routing**: [GetX](https://pub.dev/packages/get)
- **Local Storage**: [Shared Preferences](https://pub.dev/packages/shared_preferences) (Token caching & locale settings)
- **HTTP Client**: [HTTP](https://pub.dev/packages/http) (Rest API communication & Multipart files uploading)
- **File picking**: [Image Picker](https://pub.dev/packages/image_picker) & [File Picker](https://pub.dev/packages/file_picker)
- **UI & Spinners**: [Flutter Spinkit](https://pub.dev/packages/flutter_spinkit) & [Loading Indicator](https://pub.dev/packages/loading_indicator)

---

## 📁 Project Structure | هيكلية المشروع

The project follows a clean **MVC / Service-based architecture** pattern for scalability and maintainability:

```text
lib/
│
├── Const/        # Theme definitions, colors, font families, static location & entities lists
├── Controller/   # GetX Controllers for business logic separation
│   ├── App/      # Application logic (File picking, Archive fetching)
│   └── Auth/     # Authentication & OTP verification controllers
│
├── Function/     # Helper functions (Validators, custom snackbars)
├── Locale/       # Localization files (AR/EN translations, Locale controller)
├── Middleware/   # Routing middlewares (Route guards for authenticated users)
├── Model/        # Data models mapping JSON structures (e.g. ComplaintModel)
├── Service/      # API communication layers (REST API calls, Multipart requests)
│   ├── App/      # Services for complaints submission and history retrieval
│   └── Auth/     # Services for Signin, Signup, Logout, and OTP verification
│
├── View/         # UI Screens and custom widgets
│   ├── App/      # Main dashboard, submit complaint form, archive details, PDF views
│   ├── Auth/     # Splash, authentication, reception and verification views
│   └── Widget/   # Reusable UI elements (Custom DropDowns, Buttons, TextFields)
│
└── main.dart     # App entry point, GetMaterialApp initialization and routing configuration
```

---

## 🚀 Setup & Installation | الإعداد والتشغيل

### Prerequisites
- **Flutter SDK**: `>= 3.9.2`
- **Dart SDK**: `>= 3.0`
- **Backend API**: Set up and run the local backend server (e.g. Laravel/NodeJS) on port `8000` (mapped in app as `http://10.0.2.2:8000/api` for emulator debugging).

### Installation Steps

1. **Clone the Repository**
   ```bash
   git clone https://github.com/your-username/hassontest.git
   cd hassontest
   ```

2. **Install Dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure API Endpoint (Optional)**
   If you are running the backend on a custom server or IP, update the API URLs in the files inside the `lib/Service/` folder:
   - `lib/Service/Auth/Signin_Service.dart`
   - `lib/Service/App/Submit_Service.dart`

4. **Run the Application**
   ```bash
   # Detect connected devices
   flutter devices
   
   # Run in debug mode
   flutter run
   ```

---

## 🔒 Security & API Integration | التكامل البرمجي والأمان

- The application communicates with the backend via secure RESTful APIs.
- JWT/Bearer Tokens are used for session management. Once the user signs in successfully, the token is saved in `SharedPreferences`.
- Authenticated requests pass the authorization header:
  ```http
  Authorization: Bearer <your_token>
  ```
- File uploads are completed using `http.MultipartRequest` supporting parallel attachments upload.

---

## 👥 Contribution | المساهمة

Contributions are welcome! Please follow these guidelines:
1. Fork the Project.
2. Create your Feature Branch (`git checkout -b feature/AmazingFeature`).
3. Commit your Changes (`git commit -m 'Add some AmazingFeature'`).
4. Push to the Branch (`git push origin feature/AmazingFeature`).
5. Open a Pull Request.

---

## 📄 License | الترخيص

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
