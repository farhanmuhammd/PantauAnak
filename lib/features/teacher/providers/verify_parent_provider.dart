import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../parent/models/parent_profile_model.dart';

import '../services/verify_tracking_service.dart';

final verifyParentProvider =
    NotifierProvider<VerifyParentProvider, ParentProfileModel?>(
      VerifyParentProvider.new,
    );

class VerifyParentProvider extends Notifier<ParentProfileModel?> {
  final _service = VerifyTrackingService();

  @override
  ParentProfileModel? build() {
    return null;
  }

  Future<void> verify(String parentProfileId) async {
    final response = await _service.verify(parentProfileId);

    state = response.profile;
  }

  void clear() {
    state = null;
  }
}
