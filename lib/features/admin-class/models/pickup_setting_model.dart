class PickupSettingModel {
  final String id;
  final String pickupTime;

  PickupSettingModel({required this.id, required this.pickupTime});

  factory PickupSettingModel.fromJson(Map<String, dynamic> json) {
    return PickupSettingModel(
      id: json['_id'] ?? '',
      pickupTime: json['pickupTime'] ?? '',
    );
  }
}
