class SignUpModel {
  bool? success;
  String? message;

  SignUpModel({this.success, this.message});

  SignUpModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> result = <String, dynamic>{};
    result['success'] = success;
    result['message'] = message;
    return result;
  }
}
