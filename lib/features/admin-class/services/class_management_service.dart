import 'package:pantau_anak/features/admin-class/models/pickup_setting_model.dart';

import '../../../core/network/dio_client.dart';

import '../models/class_management_model.dart';

class ClassManagementService {
  Future<List<ClassManagementModel>> getClasses() async {
    final response = await DioClient.dio.get('/classes');

    final classes = response.data['data']['classes'] as List;

    return classes.map((e) => ClassManagementModel.fromJson(e)).toList();
  }

  Future<void> createClass(String name) async {
    await DioClient.dio.post('/classes', data: {'name': name});
  }

  Future<void> updateClass({required String id, required String name}) async {
    await DioClient.dio.put('/classes/$id', data: {'name': name});
  }

  Future<void> deleteClass(String id) async {
    await DioClient.dio.delete('/classes/$id');
  }

  Future<PickupSettingModel> getPickupTime() async {
    final response = await DioClient.dio.get('/settings/pickup');

    return PickupSettingModel.fromJson(response.data['data']['setting']);
  }

  Future<void> updatePickupTime(String pickupTime) async {
    await DioClient.dio.post(
      '/settings/pickup',

      data: {'pickupTime': pickupTime},
    );
  }
}
