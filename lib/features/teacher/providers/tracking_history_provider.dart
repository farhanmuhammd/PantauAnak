import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pantau_anak/features/teacher/models/appointment_model.dart';
import 'package:pantau_anak/features/teacher/services/tracking_history_service.dart';

final trackingHistoryProvider =
    NotifierProvider<TrackingHistoryProvider, List<AppointmentModel>>(
      TrackingHistoryProvider.new,
    );

class TrackingHistoryProvider extends Notifier<List<AppointmentModel>> {
  final _service = TrackingHistoryService();

  @override
  List<AppointmentModel> build() {
    return [];
  }

  Future<void> loadHistory({String? classId, String? parentProfileId}) async {
    final data = await _service.getHistory(
      classId: classId,
      parentProfileId: parentProfileId,
    );

    state = data;
  }
}
