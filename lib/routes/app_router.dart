import 'package:go_router/go_router.dart';
import 'package:pantau_anak/features/admin-child/pages/child_detail_page.dart';
import 'package:pantau_anak/features/admin-child/pages/child_management_page.dart';
import 'package:pantau_anak/features/admin-child/pages/create_child_page.dart';
import 'package:pantau_anak/features/admin-child/pages/edit_child_page.dart';
import 'package:pantau_anak/features/admin-class/models/class_management_model.dart';
import 'package:pantau_anak/features/admin-class/pages/class_management_page.dart';
import 'package:pantau_anak/features/admin-class/pages/create_class_page.dart';
import 'package:pantau_anak/features/admin-class/pages/edit_class_page.dart';
import 'package:pantau_anak/features/admin-teacher/pages/create_teacher_page.dart';
import 'package:pantau_anak/features/admin-teacher/pages/edit_teacher_page.dart';
import 'package:pantau_anak/features/admin-teacher/pages/teacher_detail_page.dart';
import 'package:pantau_anak/features/admin-teacher/pages/teacher_management_page.dart';
import 'package:pantau_anak/features/admin-tracking/pages/tracking_detail_page.dart';
import 'package:pantau_anak/features/admin-tracking/pages/tracking_management_page.dart';
import 'package:pantau_anak/features/admin/pages/admin_dashboard_page.dart';
import 'package:pantau_anak/features/journal/pages/journal_page.dart';
import 'package:pantau_anak/features/parent/pages/parent_dashboard_page.dart';
import 'package:pantau_anak/features/profile/pages/barcode_page.dart';
import 'package:pantau_anak/features/profile/pages/personal_info_page.dart';
import 'package:pantau_anak/features/profile/pages/profile_page.dart';
import 'package:pantau_anak/features/teacher-student/pages/teacher_student_page.dart';
import 'package:pantau_anak/features/teacher/pages/qr_scanner.dart';
import 'package:pantau_anak/features/teacher/pages/tracking_history_page.dart';

import '../features/auth/pages/login_page.dart';
import '../features/teacher/pages/teacher_dashboard_page.dart';
import '../features/teacher/pages/tracking_detail_page.dart';
import '../features/teacher/pages/verify_parent_page.dart';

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
        path: '/admin-dashboard',
        builder: (_, __) => const AdminDashboardPage(),
      ),
      GoRoute(
        path: '/admin/teacher/create',
        builder: (context, state) {
          return const CreateTeacherPage();
        },
      ),
      GoRoute(
        path: '/admin/teachers',
        builder: (context, state) {
          return const TeacherManagementPage();
        },
      ),

      GoRoute(
        path: '/admin/teacher/detail/:id',
        builder: (context, state) {
          final teacherId = state.pathParameters['id']!;

          return TeacherDetailPage(teacherId: teacherId);
        },
      ),

      GoRoute(
        path: '/admin/teacher/edit/:id',
        builder: (context, state) {
          return EditTeacherPage(teacherId: state.pathParameters['id']!);
        },
      ),

      GoRoute(
        path: '/admin/children',
        builder: (context, state) {
          return const ChildManagementPage();
        },
      ),

      GoRoute(
        path: '/admin/child/create',
        builder: (context, state) {
          return const CreateChildPage();
        },
      ),

      GoRoute(
        path: '/admin/child/detail/:id',
        builder: (context, state) {
          return ChildDetailPage(childId: state.pathParameters['id']!);
        },
      ),

      GoRoute(
        path: '/admin/child/edit/:id',
        builder: (context, state) {
          return EditChildPage(childId: state.pathParameters['id']!);
        },
      ),

      GoRoute(
        path: '/admin/classes',
        builder: (context, state) {
          return const ClassManagementPage();
        },
      ),

      GoRoute(
        path: '/admin/class/create',
        builder: (context, state) {
          return const CreateClassPage();
        },
      ),

      GoRoute(
        path: '/admin/class/edit/:id',
        builder: (context, state) {
          return EditClassPage(classData: state.extra as ClassManagementModel);
        },
      ),

      GoRoute(
        path: '/admin/tracking',
        builder: (context, state) {
          return const TrackingManagementPage();
        },
      ),

      GoRoute(
        path: '/admin/tracking/:id',
        builder: (context, state) {
          return TrackingDetailPageAdmin(
            trackingId: state.pathParameters['id']!,
          );
        },
      ),

      GoRoute(
        path: '/teacher/students',

        builder: (context, state) {
          return const TeacherStudentPage();
        },
      ),

      GoRoute(
        path: '/tracking-detail/:id',

        builder: (context, state) {
          final trackingId = state.pathParameters['id']!;

          return TrackingDetailPage(trackId: trackingId);
        },
      ),
      GoRoute(
        path: '/tracking-history',

        builder: (_, __) => const TrackingHistoryPage(),
      ),
      GoRoute(path: '/profile', builder: (_, __) => const ProfilePage()),
      GoRoute(
        path: '/parent-dashboard',
        builder: (_, __) => const ParentDashboardPage(),
      ),
      GoRoute(
        path: '/personal-info',
        builder: (_, __) => const PersonalInfoPage(),
      ),
      GoRoute(path: '/barcode', builder: (_, __) => const BarcodePage()),
      GoRoute(path: '/qr-scanner', builder: (_, __) => const QrScannerPage()),
      GoRoute(
        path: '/verify-parent/:id',
        builder: (context, state) {
          return VerifyParentPage(parentProfileId: state.pathParameters['id']!);
        },
      ),
      GoRoute(path: '/journal', builder: (_, __) => const JournalPage()),
    ],
  );
}
