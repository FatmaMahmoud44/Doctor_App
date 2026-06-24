class AuthModel {
  String? message;
  AuthData? data;
  bool? status;
  int? code;

  AuthModel({
    this.message,
    this.data,
    this.status,
    this.code,
  });

  AuthModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    data = json['data'] != null
        ? AuthData.fromJson(json['data'])
        : null;
    status = json['status'];
    code = json['code'];
  }

  Map<String, dynamic> toJson() {
    return {
      "message": message,
      "data": data?.toJson(),
      "status": status,
      "code": code,
    };
  }
}

class AuthData {
  String? token;
  String? username;

  AuthData({
    this.token,
    this.username,
  });

  AuthData.fromJson(Map<String, dynamic> json) {
    token = json['token'];
    username = json['username'];
  }

  Map<String, dynamic> toJson() {
    return {
      "token": token,
      "username": username,
    };
  }
}