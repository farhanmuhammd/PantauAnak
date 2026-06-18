import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/parent_profile_model.dart';
import '../services/parent_profile_service.dart';

final parentProfileProvider =
    NotifierProvider<ParentProfileProvider, ParentProfileModel?>(
      ParentProfileProvider.new,
    );

class ParentProfileProvider extends Notifier<ParentProfileModel?> {
  final _service = ParentProfileService();

  @override
  ParentProfileModel? build() {
    return null;
  }

  Future<void> loadProfile() async {
    print("LOAD PARENT PROFILE DIPANGGIL");
    final profile = await _service.getProfile();

    state = profile;
  }
}
