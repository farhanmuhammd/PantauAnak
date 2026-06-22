import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/teacher_detail_model.dart';

import '../services/teacher_service.dart';

final teacherDetailProvider =
    NotifierProvider<TeacherDetailProvider, TeacherDetailModel?>(
      TeacherDetailProvider.new,
    );

class TeacherDetailProvider extends Notifier<TeacherDetailModel?> {
  final _service = TeacherService();

  @override
  TeacherDetailModel? build() {
    return null;
  }

  Future<void> loadTeacher(String id) async {
    try {
      final teacher = await _service.getTeacherDetail(id);

      state = teacher;
    } catch (e, s) {
      print('ERROR DETAIL TEACHER');
      print(e);
      print(s);
    }
  }

  void clear() {
    state = null;
  }
}
