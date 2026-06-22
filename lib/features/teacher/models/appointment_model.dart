import 'package:intl/intl.dart';

class AppointmentModel {
  final String id;
  final String childName;
  final String parentName;

  final List<StatusHistoryModel> statusHistory;

  AppointmentModel({
    required this.id,
    required this.childName,
    required this.parentName,
    required this.statusHistory,
  });

  StatusHistoryModel get latestStatus {
    return statusHistory.last;
  }

  String get formattedStatus {
    return latestStatus.status.replaceAll('_', ' ').trim();
  }

  String get latestTime {
    final date = latestStatus.timestamp;

    return "${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}";
  }

  

  String get formattedLatestStatus {
    return latestStatus.status
        .replaceAll('_', ' ')
        .split(' ')
        .map((e) => e[0].toUpperCase() + e.substring(1))
        .join(' ');
  }

  String get formattedLatestTime {
    return DateFormat('dd/MM/yyyy, HH:mm').format(latestStatus.timestamp);
  }

  factory AppointmentModel.fromJson(Map<String, dynamic> json) {
    return AppointmentModel(
      id: json['_id'],

      childName: json['parentProfileId']['children'][0]['fullName'],

      parentName: json['parentProfileId']['parents'][0]['fullName'],

      statusHistory: (json['statusHistory'] as List)
          .map((e) => StatusHistoryModel.fromJson(e))
          .toList(),
    );
  }
}

class StatusHistoryModel {
  final String status;
  final DateTime timestamp;

  StatusHistoryModel({required this.status, required this.timestamp});

  factory StatusHistoryModel.fromJson(Map<String, dynamic> json) {
    return StatusHistoryModel(
      status: json['status'] ?? '',
      timestamp: DateTime.parse(json['timestamp']),
    );
  }
}
