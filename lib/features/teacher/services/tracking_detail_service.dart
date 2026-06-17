import '../../../core/network/dio_client.dart';

import '../models/tracking_detail_model.dart';

class TrackingDetailService {
  Future<TrackingDetailModel> getDetail(String trackId) async {
    final response = await DioClient.dio.get('/tracking/$trackId');

    return TrackingDetailModel.fromJson(response.data);
  }
}
