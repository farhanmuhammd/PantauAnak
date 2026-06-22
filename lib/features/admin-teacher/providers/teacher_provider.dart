import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pantau_anak/features/admin-teacher/models/create_teacher_request.dart';

import '../models/teacher_model.dart';
import '../services/teacher_service.dart';

final teacherManagementProvider =
    NotifierProvider<TeacherManagementProvider, List<TeacherModel>>(
      TeacherManagementProvider.new,
    );

class TeacherManagementProvider extends Notifier<List<TeacherModel>> {
  final _service = TeacherService();

  @override
  List<TeacherModel> build() {
    return [];
  }

  Future<void> createTeacher(CreateTeacherRequest request) async {
    await _service.createTeacher(request);

    await loadTeachers();
  }

  Future<void> loadTeachers() async {
    state = await _service.getTeachers();
  }
}
