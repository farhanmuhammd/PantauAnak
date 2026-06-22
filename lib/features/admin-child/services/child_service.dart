import 'package:pantau_anak/features/admin-child/models/child_detail_model.dart';

import '../../../core/network/dio_client.dart';

import '../models/child_model.dart';

class ChildService {
  Future<List<ChildModel>> getChildren() async {
    final response = await DioClient.dio.get('/parent-profiles');

    final profiles = response.data['data']['profiles'] as List;

    return profiles.map((e) => ChildModel.fromJson(e)).toList();
  }

  Future<void> createChild(Map<String, dynamic> data) async {
    await DioClient.dio.post('/parent-profiles', data: data);
  }

  Future<void> updateChild({
    required String id,
    required Map<String, dynamic> data,
  }) async {
    await DioClient.dio.put('/parent-profiles/$id', data: data);
  }

  Future<void> deleteChild(String id) async {
    await DioClient.dio.delete('/parent-profiles/$id');
  }

  Future<ChildDetailModel> getChildDetail(String id) async {
    final response = await DioClient.dio.get('/parent-profiles/$id');

    return ChildDetailModel.fromJson(response.data['data']);
  }
}
