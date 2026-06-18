import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../teacher/models/appointment_model.dart';

import '../services/parent_appointment_service.dart';

final parentAppointmentProvider =
    NotifierProvider<ParentAppointmentProvider, List<AppointmentModel>>(
      ParentAppointmentProvider.new,
    );

class ParentAppointmentProvider extends Notifier<List<AppointmentModel>> {
  final _service = ParentAppointmentService();

  @override
  List<AppointmentModel> build() {
    return [];
  }

  Future<void> loadAppointments(String parentProfileId) async {
    final data = await _service.getAppointments(parentProfileId);

    state = data;
  }
}
