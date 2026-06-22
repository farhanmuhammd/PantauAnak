import 'package:pantau_anak/features/admin-teacher/models/create_teacher_request.dart';
import 'package:pantau_anak/features/admin-teacher/models/teacher_detail_model.dart';

import '../../../core/network/dio_client.dart';

import '../models/teacher_model.dart';

class TeacherService {
  Future<void> createTeacher(CreateTeacherRequest request) async {
    await DioClient.dio.post('/teacher-profiles', data: request.toJson());
  }

  Future<TeacherDetailModel> getTeacherDetail(String id) async {
    final response = await DioClient.dio.get('/teacher-profiles/$id');

    return TeacherDetailModel.fromJson(response.data['data']);
  }

  Future<void> updateTeacher({
    required String id,
    required Map<String, dynamic> data,
  }) async {
    await DioClient.dio.put('/teacher-profiles/$id', data: data);
  }

  Future<void> deleteTeacher(String id) async {
    await DioClient.dio.delete('/teacher-profiles/$id');
  }

  Future<List<TeacherModel>> getTeachers() async {
    final response = await DioClient.dio.get('/teacher-profiles');

    final teachers = response.data['data']['profiles'] as List;

    return teachers.map((e) => TeacherModel.fromJson(e)).toList();
  }
}
