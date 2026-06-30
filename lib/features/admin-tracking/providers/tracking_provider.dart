import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/tracking_model.dart';
import '../services/tracking_service.dart';

final trackingProvider =
    NotifierProvider<TrackingProvider, List<TrackingModel>>(
      TrackingProvider.new,
    );

class TrackingProvider extends Notifier<List<TrackingModel>> {
  final _service = TrackingService();

  @override
  List<TrackingModel> build() {
    return [];
  }

  Future<void> loadTrackings() async {
    state = await _service.getTrackings();
  }
}
