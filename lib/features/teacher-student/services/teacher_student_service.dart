import '../../../core/network/dio_client.dart';

import '../models/teacher_student_model.dart';

class TeacherStudentService {
  Future<List<TeacherStudentModel>> getStudents() async {
    final response = await DioClient.dio.get('/parent-profiles');

    final profiles = response.data['data']['profiles'] as List;

    print('TOTAL PROFILE: ${profiles.length}');

    return profiles.map((e) {
      try {
        return TeacherStudentModel.fromJson(e);
      } catch (err) {
        print(err);
        rethrow;
      }
    }).toList();
  }
}
