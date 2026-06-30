import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/dashboard_model.dart';
import '../services/dashboard_service.dart';

final dashboardProvider = NotifierProvider<DashboardProvider, DashboardModel?>(
  DashboardProvider.new,
);

class DashboardProvider extends Notifier<DashboardModel?> {
  final _service = DashboardService();

  @override
  DashboardModel? build() {
    return null;
  }

  Future<void> loadDashboard() async {
    state = await _service.getDashboard();
  }
}
