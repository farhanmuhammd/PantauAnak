import 'package:pantau_anak/core/network/dio_client.dart';
import 'package:pantau_anak/features/teacher/models/teacher_profile_model.dart';

class TeacherProfileService {
  Future<TeacherProfileModel> getProfile() async {
    final response = await DioClient.dio.get('/teacher-profiles/me');

    return TeacherProfileModel.fromJson(response.data);
  }
}
