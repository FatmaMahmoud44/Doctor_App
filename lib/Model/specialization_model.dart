import 'doctor_model.dart';
class SpecializationsResponse {
  final String message;
  final List<SpecializationModel> data;
  final bool status;
  final int code;

  SpecializationsResponse({
    required this.message,
    required this.data,
    required this.status,
    required this.code,
  });

  factory SpecializationsResponse.fromJson(Map<String, dynamic> json) {
    return SpecializationsResponse(
      message: json['message'],
      data: (json['data'] as List)
          .map((e) => SpecializationModel.fromJson(e))
          .toList(),
      status: json['status'],
      code: json['code'],
    );
  }
}
class SpecializationModel {
  int? id;
  String? name;
  List<DoctorModel>? doctors;

  SpecializationModel({
    this.id,
    this.name,
    this.doctors,
  });

  SpecializationModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];

    if (json['doctors'] != null) {
      doctors = <DoctorModel>[];
      json['doctors'].forEach((v) {
        doctors!.add(DoctorModel.fromJson(v));
      });
    }
  }
}