import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/tracking_action_service.dart';

final trackingActionProvider = Provider<TrackingActionService>(
  (ref) => TrackingActionService(),
);
