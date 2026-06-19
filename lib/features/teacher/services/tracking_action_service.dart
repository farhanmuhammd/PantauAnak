import '../../../core/network/dio_client.dart';

class TrackingActionService {
  Future<Map<String, dynamic>> startTracking(String parentProfileId) async {
    final response = await DioClient.dio.put(
      '/tracking/$parentProfileId/start',
    );

    return response.data;
  }

  Future<Map<String, dynamic>> arrived(String parentProfileId) async {
    final response = await DioClient.dio.put(
      '/tracking/$parentProfileId/arrived',
    );

    return response.data;
  }
}
