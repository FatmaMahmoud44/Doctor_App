import 'package:doctor_app/Model/specialization_model.dart';

import 'city_model.dart';
class DoctorsResponse {
  final String message;
  final List<DoctorModel> data;
  final bool status;
  final int code;

  DoctorsResponse({
    required this.message,
    required this.data,
    required this.status,
    required this.code,
  });

  factory DoctorsResponse.fromJson(Map<String, dynamic> json) {
    return DoctorsResponse(
      message: json['message'],
      data: (json['data'] as List)
          .map((e) => DoctorModel.fromJson(e))
          .toList(),
      status: json['status'],
      code: json['code'],
    );
  }
}
class DoctorModel {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String photo;
  final String gender;
  final String address;
  final String description;
  final String degree;
  final int appointPrice;

  final String startTime;
  final String endTime;
  final SpecializationModel specialization;
  final CityModel city;

  DoctorModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.photo,
    required this.gender,
    required this.address,
    required this.description,
    required this.degree,
    required this.appointPrice,
    required this.startTime,
    required this.endTime,
    required this.specialization,
    required this.city,

  });

  factory DoctorModel.fromJson(Map<String, dynamic> json) {
    return DoctorModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      photo: json['photo'],
      gender: json['gender'],
      address: json['address'],
      description: json['description'],
      degree: json['degree'],
      appointPrice: json['appoint_price'],
      startTime: json['start_time'],
      endTime: json['end_time'],

      specialization:
      SpecializationModel.fromJson(json['specialization']),
        city: CityModel.fromJson(json['city']),

      //city: CityModel.fromJson(json['city']),
    );
  }
}
