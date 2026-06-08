# PantauAnak Mobile App

Aplikasi mobile PantauAnak yang dibangun menggunakan Flutter sebagai client dan Node.js sebagai backend REST API.

## Teknologi yang Digunakan

### Frontend (Mobile)

* Flutter
* Riverpod
* Dio
* GoRouter
* Flutter Secure Storage
* Google Fonts

### Backend

* Node.js
* Express.js
* JWT Authentication
* MonggoDb

---

# Arsitektur Project

Aplikasi menggunakan pendekatan **Feature Based Structure** agar sederhana, mudah dipahami, dan mudah dikembangkan.

```text
lib/
│
├── core/
│   ├── constants/
│   ├── network/
│   ├── storage/
│   ├── theme/
│   └── utils/
│
├── shared/
│   └── widgets/
    └── models/
│
├── features/
│   ├── auth/
│   ├── dashboard/
│   ├── profile/
│   └── ...
│
├── routes/
│
├── app.dart
└── main.dart
```

---

# State Management

Project menggunakan Riverpod.

Contoh penggunaan:

```dart
final authProvider =
    NotifierProvider<AuthProvider, AuthState>(
  AuthProvider.new,
);
```

---

# Networking

Project menggunakan Dio sebagai HTTP Client.

Konfigurasi berada pada:

```text
lib/core/network/dio_client.dart
```

Contoh request:

```dart
final response = await DioClient.dio.post(
  '/auth/login',
  data: request.toJson(),
);
```

---

# Authentication

Metode autentikasi menggunakan JWT.

Flow:

```text
Login Page
    ↓
Riverpod Provider
    ↓
Auth Service
    ↓
Node.js API
    ↓
JWT Token
    ↓
Secure Storage
    ↓
Dashboard
```

---

# Struktur Feature

Contoh Feature Authentication:

```text
features/
└── auth/
    │
    ├── models/
    │   ├── login_request.dart
    │   ├── login_response.dart
    │   └── user_model.dart
    │
    ├── services/
    │   └── auth_service.dart
    │
    ├── providers/
    │   └── auth_provider.dart
    │
    └── pages/
        ├── login_page.dart
        ├── splash_page.dart
        └── onboarding_page.dart
```

---

# Reusable Widgets

Semua widget yang dapat digunakan ulang ditempatkan pada:

```text
lib/shared/widgets/
```

Contoh:

```text
custom_button.dart
custom_input.dart
custom_password_input.dart
loading_widget.dart
app_dialog.dart
```

---

# Environment Setup

## Clone Repository

```bash
git clone <repository-url>
```

## Install Dependency

```bash
flutter pub get
```

## Run Application

```bash
flutter run
```

## Run Web

```bash
flutter run -d chrome
```

---

# Konfigurasi API

File:

```text
lib/core/constants/api_constant.dart
```

Contoh:

```dart
class ApiConstant {
  static const String baseUrl =
      'http://localhost:3000/api';
}
```

Untuk Android Emulator gunakan:

```text
http://localhost:3000/api
```

---

# Asset Structure

```text
assets/
│
├── images/
├── icons/
└── animations/
```

Tambahkan pada pubspec.yaml:

```yaml
flutter:
  assets:
    - assets/images/
    - assets/icons/
```

---

# Routing

Project menggunakan GoRouter.

File:

```text
lib/routes/app_router.dart
```

Contoh:

```dart
GoRoute(
  path: '/login',
  builder: (_, __) => const LoginPage(),
)
```

---

# Code Convention

## File Naming

Gunakan snake_case.

Contoh:

```text
login_page.dart
auth_provider.dart
user_model.dart
```

## Class Naming

Gunakan PascalCase.

Contoh:

```dart
class LoginPage {}
class AuthProvider {}
class UserModel {}
```

## Variable Naming

Gunakan camelCase.

Contoh:

```dart
final usernameController;
final authProvider;
```

---

# Development Workflow

1. Membuat Model
2. Membuat Service
3. Membuat Provider
4. Membuat UI
5. Integrasi API
6. Testing
7. Release

---

# Folder Responsibility

## Models

Digunakan untuk mapping data API.

```dart
UserModel.fromJson()
```

## Services

Digunakan untuk komunikasi dengan backend.

```dart
AuthService
StudentService
ProfileService
```

## Providers

Digunakan untuk mengelola state aplikasi.

```dart
AuthProvider
StudentProvider
```

## Pages

Digunakan untuk menampilkan UI.

```dart
LoginPage
DashboardPage
ProfilePage
```

---

# Future Features

* Authentication
* Dashboard
* Profile
* Monitoring Anak
* Riwayat Aktivitas
* Notifikasi
* CRUD Data Anak
* Upload Foto
* Push Notification

---

# Author

PantauAnak Mobile App

Built with Flutter & Node.js
