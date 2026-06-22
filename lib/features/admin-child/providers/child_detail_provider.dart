import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/child_detail_model.dart';

import '../services/child_service.dart';

final childDetailProvider =
    NotifierProvider<ChildDetailProvider, ChildDetailModel?>(
      ChildDetailProvider.new,
    );

class ChildDetailProvider extends Notifier<ChildDetailModel?> {
  final _service = ChildService();

  @override
  ChildDetailModel? build() {
    return null;
  }

  Future<void> loadChild(String id) async {
    state = await _service.getChildDetail(id);
  }
}
