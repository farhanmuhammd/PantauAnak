import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/class_model.dart';
import '../services/class_service.dart';

final classProvider = NotifierProvider<ClassProvider, List<ClassModel>>(
  ClassProvider.new,
);

class ClassProvider extends Notifier<List<ClassModel>> {
  final _service = ClassService();

  @override
  List<ClassModel> build() {
    return [];
  }

  Future<void> loadClasses() async {
    state = await _service.getClasses();
  }
}
