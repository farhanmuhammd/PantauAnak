import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/tracking_detail_model.dart';
import '../services/tracking_detail_service.dart';

final trackingDetailProvider =
    StateNotifierProvider<TrackingDetailNotifier, TrackingDetailModel?>(
      (ref) => TrackingDetailNotifier(),
    );

class TrackingDetailNotifier extends StateNotifier<TrackingDetailModel?> {
  TrackingDetailNotifier() : super(null);

  final _service = TrackingDetailService();

  Future<void> loadDetail(String trackId) async {
    final data = await _service.getDetail(trackId);

    state = data;
  }
}
