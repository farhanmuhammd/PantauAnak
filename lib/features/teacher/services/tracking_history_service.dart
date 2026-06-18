import 'package:pantau_anak/core/network/dio_client.dart';
import 'package:pantau_anak/features/teacher/models/appointment_model.dart';

class TrackingHistoryService {
  Future<List<AppointmentModel>> getHistory({
    String? classId,
    String? parentProfileId,
  }) async {
    final response = await DioClient.dio.get(
      '/tracking/history',
      queryParameters: {
        if (classId != null) 'classId': classId,

        if (parentProfileId != null) 'parentProfileId': parentProfileId,
      },
    );

    final history = response.data['data']['history'] as List;

    return history.map((e) => AppointmentModel.fromJson(e)).toList();
  }
}
