import 'package:go_router/go_router.dart';

import '../features/auth/pages/login_page.dart';
import '../features/teacher/pages/teacher_dashboard_page.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/login',
    routes: [
      GoRoute(path: '/login', builder: (_, __) => const LoginPage()),
      GoRoute(
        path: '/teacher-dashboard',
        builder: (_, __) => const TeacherDashboardPage(),
      ),
    ],
  );
}
