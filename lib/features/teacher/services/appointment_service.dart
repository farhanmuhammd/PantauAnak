import '../../../core/network/dio_client.dart';

import '../models/appointment_model.dart';

class AppointmentService {
  Future<List<AppointmentModel>>
      getAppointments(
    String classId,
  ) async {

    final response =
        await DioClient.dio.get(
      '/tracking/class/$classId',
      queryParameters: {
        'limit': 3,
      },
    );

    final trackings =
        response.data['data']
            ['trackings'] as List;

    return trackings
        .map(
          (e) =>
              AppointmentModel
                  .fromJson(e),
        )
        .toList();
  }
}