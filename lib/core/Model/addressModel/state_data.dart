class StateData {
  bool? success;
  String? message;
  List<Data>? data;

  StateData({this.success, this.message, this.data});

  StateData.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> result = <String, dynamic>{};
    result['success'] = success;
    result['message'] = message;
    if (data != null) {
      result['data'] = data!.map((v) => v.toJson()).toList();
    }
    return result;
  }
}

class Data {
  int? id;
  int? countryId;
  String? name;
  dynamic createdAt;
  dynamic updatedAt;
  dynamic deletedAt;

  Data({
    this.id,
    this.countryId,
    this.name,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    countryId = json['country_id'];
    name = json['name'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> result = <String, dynamic>{};
    result['id'] = id;
    result['country_id'] = countryId;
    result['name'] = name;
    result['created_at'] = createdAt;
    result['updated_at'] = updatedAt;
    result['deleted_at'] = deletedAt;
    return result;
  }
}
