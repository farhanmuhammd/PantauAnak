import 'package:go_router/go_router.dart';

import '../features/auth/pages/login_page.dart';
import '../features/teacher/pages/teacher_dashboard_page.dart';
import '../features/teacher/pages/tracking_detail_page.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/login',
    routes: [
      GoRoute(path: '/login', builder: (_, __) => const LoginPage()),
      GoRoute(
        path: '/teacher-dashboard',
        builder: (_, __) => const TeacherDashboardPage(),
      ),
      GoRoute(
        path: '/tracking-detail/:id',

        builder: (context, state) {
          final trackingId = state.pathParameters['id']!;

          return TrackingDetailPage(trackId: trackingId);
        },
      ),
    ],
  );
}
