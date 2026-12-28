class CountryData {
  bool? success;
  String? message;
  List<Data>? data;

  CountryData({this.success, this.message, this.data});

  CountryData.fromJson(Map<String, dynamic> json) {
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
  String? sortname;
  String? name;
  int? phonecode;
  dynamic createdAt;
  String? updatedAt;
  dynamic deletedAt;

  Data({
    this.id,
    this.sortname,
    this.name,
    this.phonecode,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    sortname = json['sortname'];
    name = json['name'];
    phonecode = json['phonecode'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> result = <String, dynamic>{};
    result['id'] = id;
    result['sortname'] = sortname;
    result['name'] = name;
    result['phonecode'] = phonecode;
    result['created_at'] = createdAt;
    result['updated_at'] = updatedAt;
    result['deleted_at'] = deletedAt;
    return result;
  }
}
