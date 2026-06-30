import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pantau_anak/features/admin-class/models/pickup_setting_model.dart';

import '../models/class_management_model.dart';
import '../services/class_management_service.dart';

final classManagementProvider =
    NotifierProvider<ClassManagementProvider, List<ClassManagementModel>>(
      ClassManagementProvider.new,
    );

class ClassManagementProvider extends Notifier<List<ClassManagementModel>> {
  @override
  List<ClassManagementModel> build() {
    return [];
  }

  Future<void> loadClasses() async {
    state = await _service.getClasses();
  }
}

final _service = ClassManagementService();

final pickupTimeProvider =
    NotifierProvider<PickupTimeProvider, PickupSettingModel?>(
      PickupTimeProvider.new,
    );

class PickupTimeProvider extends Notifier<PickupSettingModel?> {
  final _service = ClassManagementService();

  @override
  PickupSettingModel? build() {
    return null;
  }

  Future<void> loadPickupTime() async {
    state = await _service.getPickupTime();
  }

  Future<void> updateTime(String time) async {
    await _service.updatePickupTime(time);

    await loadPickupTime();
  }
}
