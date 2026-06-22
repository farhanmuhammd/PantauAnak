import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/child_model.dart';

import '../services/child_service.dart';

final childProvider = NotifierProvider<ChildProvider, List<ChildModel>>(
  ChildProvider.new,
);

class ChildProvider extends Notifier<List<ChildModel>> {
  final _service = ChildService();

  @override
  List<ChildModel> build() {
    return [];
  }

  Future<void> loadChildren() async {
    state = await _service.getChildren();
  }
}
