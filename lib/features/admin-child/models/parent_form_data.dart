import 'package:flutter/material.dart';

class ParentFormData {
  final TextEditingController fullNameController;

  final TextEditingController birthPlaceController;

  final TextEditingController phoneController;

  String gender;

  DateTime? birthDate;

  ParentFormData({
    required this.fullNameController,
    required this.birthPlaceController,
    required this.phoneController,
    this.gender = 'male',
    this.birthDate,
  });
}
