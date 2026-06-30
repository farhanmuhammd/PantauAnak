import '../../admin-teacher/services/teacher_service.dart';
import '../../admin-child/services/child_service.dart';
import '../../admin-class/services/class_management_service.dart';
import '../../admin-tracking/services/tracking_service.dart';

import '../models/dashboard_model.dart';

class DashboardService {
  final teacherService = TeacherService();

  final childService = ChildService();

  final classService = ClassManagementService();

  final trackingService = TrackingService();

  Future<DashboardModel> getDashboard() async {
    final teachers = await teacherService.getTeachers();

    final children = await childService.getChildren();

    final classes = await classService.getClasses();

    final trackings = await trackingService.getTrackings();

    final waitingPickup = trackings
        .where((e) => e.status == 'waiting_pickup')
        .length;

    final onTheWay = trackings.where((e) => e.status == 'on_the_way').length;

    final arrivedHome = trackings
        .where((e) => e.status == 'arrived_home')
        .length;

    final recentTrackings = [...trackings];

    recentTrackings.sort((a, b) => b.createdAt.compareTo(a.createdAt));

    return DashboardModel(
      totalTeachers: teachers.length,
      totalStudents: children.length,
      totalClasses: classes.length,
      totalTrackings: trackings.length,

      waitingPickup: waitingPickup,
      onTheWay: onTheWay,
      arrivedHome: arrivedHome,

      recentTrackings: recentTrackings.take(5).toList(),
    );
  }
}
