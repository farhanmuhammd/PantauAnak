import '../../../core/network/dio_client.dart';

import '../../teacher/models/appointment_model.dart';

class ParentAppointmentService {
  Future<List<AppointmentModel>> getAppointments(String parentProfileId) async {
    final response = await DioClient.dio.get(
      '/tracking/today',
      queryParameters: {'parentProfileId': parentProfileId, 'limit': 3},
    );

    final trackings = response.data['data']['trackings'] as List;

    return trackings.map((e) => AppointmentModel.fromJson(e)).toList();
  }
}
