import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pantau_anak/features/teacher-student/models/teacher_student_model.dart';
import 'package:pantau_anak/features/teacher-student/services/teacher_student_service.dart';

final teacherStudentProvider =
    NotifierProvider<TeacherStudentProvider, List<TeacherStudentModel>>(
      TeacherStudentProvider.new,
    );

class TeacherStudentProvider extends Notifier<List<TeacherStudentModel>> {
  final _service = TeacherStudentService();

  @override
  List<TeacherStudentModel> build() {
    return [];
  }

  Future<void> loadStudents() async {
    final students = await _service.getStudents();

    state = students;
  }
}
