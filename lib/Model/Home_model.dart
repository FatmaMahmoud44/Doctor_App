import 'package:doctor_app/Model/specialization_model.dart';

import 'doctor_model.dart';

class HomeModel {
  String? message;
  List<SpecializationModel>? data;
  bool? status;
  int? code;

  HomeModel({
    this.message,
    this.data,
    this.status,
    this.code,
  });

  HomeModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    code = json['code'];

    if (json['data'] != null) {
      data = <SpecializationModel>[];
      json['data'].forEach((v) {
        data!.add(SpecializationModel.fromJson(v));
      });
    }
  }
}
