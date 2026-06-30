import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/tracking_detail_model.dart';
import '../services/tracking_service.dart';

final trackingDetailProvider =
    NotifierProvider<TrackingDetailProvider, TrackingDetailModel?>(
      TrackingDetailProvider.new,
    );

class TrackingDetailProvider extends Notifier<TrackingDetailModel?> {
  final _service = TrackingService();

  @override
  TrackingDetailModel? build() {
    return null;
  }

  Future<void> loadTracking(String id) async {
    state = await _service.getTrackingDetail(id);
  }
}
