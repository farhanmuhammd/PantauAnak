import '../../../core/network/dio_client.dart';

import '../models/verify_tracking_response.dart';

class VerifyTrackingService {
  Future<VerifyTrackingResponse> verify(String parentProfileId) async {
    final response = await DioClient.dio.get(
      '/tracking/verify/$parentProfileId',
    );

    return VerifyTrackingResponse.fromJson(response.data['data']);
  }
}
