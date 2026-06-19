import '../../../core/network/dio_client.dart';

class ParentDetailService {
  Future<Map<String, dynamic>> getDetail(String id) async {
    final response = await DioClient.dio.get('/parent-profiles/$id');

    return response.data;
  }
}
