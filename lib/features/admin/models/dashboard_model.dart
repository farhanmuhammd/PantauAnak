import '../../admin-tracking/models/tracking_model.dart';

class DashboardModel {
  final int totalTeachers;
  final int totalStudents;
  final int totalClasses;
  final int totalTrackings;

  final int waitingPickup;
  final int onTheWay;
  final int arrivedHome;

  final List<TrackingModel> recentTrackings;

  DashboardModel({
    required this.totalTeachers,
    required this.totalStudents,
    required this.totalClasses,
    required this.totalTrackings,
    required this.waitingPickup,
    required this.onTheWay,
    required this.arrivedHome,
    required this.recentTrackings,
  });
}
