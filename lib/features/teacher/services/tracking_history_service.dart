import 'package:pantau_anak/core/network/dio_client.dart';
import 'package:pantau_anak/features/teacher/models/appointment_model.dart';

class TrackingHistoryService {
  Future<List<AppointmentModel>> getHistory(String classId) async {
    final response = await DioClient.dio.get('/tracking/class/$classId');

    final trackings = response.data['data']['trackings'] as List;

    return trackings.map((e) => AppointmentModel.fromJson(e)).toList();
  }
}
