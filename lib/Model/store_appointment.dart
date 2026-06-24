import 'Appoinments_model.dart';

class StoreAppointmentModel {
  final String message;
  final AppointmentModel data;
  final bool status;
  final int code;

  StoreAppointmentModel({
    required this.message,
    required this.data,
    required this.status,
    required this.code,
  });

  factory StoreAppointmentModel.fromJson(Map<String, dynamic> json) {
    return StoreAppointmentModel(
      message: json['message'],
      data: AppointmentModel.fromJson(json['data']),
      status: json['status'],
      code: json['code'],
    );
  }
}