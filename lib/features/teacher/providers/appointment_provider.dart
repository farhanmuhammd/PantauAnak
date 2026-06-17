import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/appointment_model.dart';
import '../services/appointment_service.dart';

final appointmentProvider =
    NotifierProvider<AppointmentProvider, List<AppointmentModel>>(
      AppointmentProvider.new,
    );

class AppointmentProvider extends Notifier<List<AppointmentModel>> {
  final _service = AppointmentService();

  @override
  List<AppointmentModel> build() {
    return [];
  }

  Future<void> loadAppointments(String classId) async {
    final data = await _service.getAppointments(classId);

    state = data;
  }
}
