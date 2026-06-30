import '../../../core/network/dio_client.dart';

import '../models/tracking_model.dart';
import '../models/tracking_detail_model.dart';

class TrackingService {
  Future<List<TrackingModel>> getTrackings() async {
    final response = await DioClient.dio.get('/tracking/history');

    final history = response.data['data']['history'] as List;

    return history.map((e) => TrackingModel.fromJson(e)).toList();
  }

  Future<TrackingDetailModel> getTrackingDetail(String id) async {
    final response = await DioClient.dio.get('/tracking/$id');

    return TrackingDetailModel.fromJson(response.data['data']);
  }

  Future<void> deleteTracking(String id) async {
    await DioClient.dio.delete('/tracking/$id');
  }
}
