import 'package:intl/intl.dart';

class TrackingStatusHistory {
  final String status;
  final DateTime timestamp;

  TrackingStatusHistory({required this.status, required this.timestamp});

  String get formattedTime {
    return DateFormat('HH.mm, dd MMM yyyy').format(timestamp.toLocal());
  }

  factory TrackingStatusHistory.fromJson(Map<String, dynamic> json) {
    return TrackingStatusHistory(
      status: json['status'] ?? '',
      timestamp: DateTime.parse(json['timestamp']),
    );
  }
  String get formattedStatus {
    return status
        .replaceAll('_', ' ')
        .split(' ')
        .map(
          (word) => word.isEmpty
              ? ''
              : '${word[0].toUpperCase()}${word.substring(1)}',
        )
        .join(' ');
  }
}

class TrackingDetailModel {
  final String id;
  final String childName;
  final String parentName;
  final String className;
  final String status;
  final String parentProfileId;

  final List<TrackingStatusHistory> statusHistory;

  TrackingDetailModel({
    required this.id,
    required this.childName,
    required this.parentName,
    required this.className,
    required this.status,
    required this.statusHistory,
    required this.parentProfileId,
  });

  TrackingStatusHistory get latestStatus {
    return statusHistory.last;
  }

  String get formattedLatestStatus {
    return latestStatus.status
        .replaceAll('_', ' ')
        .split(' ')
        .map(
          (word) => word.isEmpty
              ? ''
              : '${word[0].toUpperCase()}${word.substring(1)}',
        )
        .join(' ');
  }

  factory TrackingDetailModel.fromJson(Map<String, dynamic> json) {
    final tracking = json['data']['tracking'];

    return TrackingDetailModel(
      id: tracking['_id'],

      parentProfileId: tracking['parentProfileId']['_id'],

      childName: tracking['parentProfileId']['children'][0]['fullName'],

      parentName: tracking['parentProfileId']['parents'][0]['fullName'],

      className: tracking['classId']['name'],

      status: tracking['status'],

      statusHistory: (tracking['statusHistory'] as List)
          .map((e) => TrackingStatusHistory.fromJson(e))
          .toList(),
    );
  }
}
