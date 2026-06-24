class UserProfileModel {
  String? message;
  List<UserData>? data;
  bool? status;
  int? code;

  UserProfileModel({
    this.message,
    this.data,
    this.status,
    this.code,
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    return UserProfileModel(
      message: json['message'],
      status: json['status'],
      code: json['code'],
      data: json['data'] != null
          ? (json['data'] as List)
          .map((e) => UserData.fromJson(e))
          .toList()
          : [],
    );
  }
}

class UserData {
  int? id;
  String? name;
  String? email;
  String? phone;
  String? gender;

  UserData({
    this.id,
    this.name,
    this.email,
    this.phone,
    this.gender,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      gender: json['gender'],
    );
  }
}