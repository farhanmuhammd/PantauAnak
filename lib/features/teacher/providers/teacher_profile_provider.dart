import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/teacher_profile_model.dart';
import '../services/teacher_profile_service.dart';

final teacherProfileProvider =
    NotifierProvider<TeacherProfileProvider, TeacherProfileModel?>(
      TeacherProfileProvider.new,
    );

class TeacherProfileProvider extends Notifier<TeacherProfileModel?> {
  final _service = TeacherProfileService();

  @override
  TeacherProfileModel? build() {
    return null;
  }

  Future<void> loadProfile() async {
    final profile = await _service.getProfile();

    state = profile;
  }
}
