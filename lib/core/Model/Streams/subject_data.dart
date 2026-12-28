class SubjectData {
  bool? success;
  String? message;
  List<Data>? data;

  SubjectData({this.success, this.message, this.data});

  SubjectData.fromJson(Map<String, dynamic> json) {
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
  String? uuid;
  String? streamUuid;
  String? title;
  String? slug;
  dynamic status;
  dynamic isStandard;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  int? isSelected;

  Data({
    this.id,
    this.uuid,
    this.streamUuid,
    this.title,
    this.slug,
    this.status,
    this.isStandard,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.isSelected,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    uuid = json['uuid'];
    streamUuid = json['stream_uuid'];
    title = json['title'];
    slug = json['slug'];
    status = json['status'];
    isStandard = json['is_standard'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    isSelected = json['is_selected'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> result = <String, dynamic>{};
    result['id'] = id;
    result['uuid'] = uuid;
    result['stream_uuid'] = streamUuid;
    result['title'] = title;
    result['slug'] = slug;
    result['status'] = status;
    result['is_standard'] = isStandard;
    result['deleted_at'] = deletedAt;
    result['created_at'] = createdAt;
    result['updated_at'] = updatedAt;
    result['is_selected'] = isSelected;
    return result;
  }
}
