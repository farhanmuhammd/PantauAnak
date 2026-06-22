import '../../../core/network/dio_client.dart';

import '../models/class_model.dart';

class ClassService {
  Future<List<ClassModel>> getClasses() async {
    final response = await DioClient.dio.get('/classes');

    final classes = response.data['data']['classes'] as List;

    return classes.map((e) => ClassModel.fromJson(e)).toList();
  }
}
