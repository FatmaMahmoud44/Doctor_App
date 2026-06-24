class CityResponse {
  final String message;
  final List<CityModel> data;
  final bool status;
  final int code;

  CityResponse({
    required this.message,
    required this.data,
    required this.status,
    required this.code,
  });

  factory CityResponse.fromJson(Map<String, dynamic> json) {
    return CityResponse(
      message: json['message'],
      data: List<CityModel>.from(
        json['data'].map((e) => CityModel.fromJson(e)),
      ),
      status: json['status'],
      code: json['code'],
    );
  }
}
class CityModel {
  final int id;
  final String name;
  final Governrate governrate;

  CityModel({
    required this.id,
    required this.name,
    required this.governrate,
  });

  factory CityModel.fromJson(Map<String, dynamic> json) {
    return CityModel(
      id: json['id'],
      name: json['name'],
      governrate: Governrate.fromJson(json['governrate']),
    );
  }
}
class Governrate {
  final int id;
  final String name;

  Governrate({
    required this.id,
    required this.name,
  });

  factory Governrate.fromJson(Map<String, dynamic> json) {
    return Governrate(
      id: json['id'],
      name: json['name'],
    );
  }
}