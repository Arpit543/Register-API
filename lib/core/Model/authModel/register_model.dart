class RegisterUserData {
  bool? success;
  String? message;
  Data? data;

  RegisterUserData({this.success, this.message, this.data});

  RegisterUserData.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> result = <String, dynamic>{};
    result['success'] = success;
    result['message'] = message;
    if (data != null) {
      result['data'] = data!.toJson();
    }
    return result;
  }
}

class Data {
  String? name;
  String? email;
  String? password;
  String? mobile;
  int? country;
  int? state;
  int? city;
  String? universityName;
  String? collegeName;
  String? preferredLanguage;
  String? otherInformation;
  String? streamUuid;
  String? subjects;
  int? accessToken;

  Data({
    this.name,
    this.email,
    this.password,
    this.mobile,
    this.country,
    this.state,
    this.city,
    this.universityName,
    this.collegeName,
    this.preferredLanguage,
    this.otherInformation,
    this.streamUuid,
    this.subjects,
    this.accessToken,
  });

  Data.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    email = json['email'];
    password = json['password'];
    mobile = json['mobile'];
    country = json['country'];
    state = json['state'];
    city = json['city'];
    universityName = json['university_name'];
    collegeName = json['college_name'];
    preferredLanguage = json['preferred_language'];
    otherInformation = json['other_information'];
    streamUuid = json['stream_uuid'];
    subjects = json['subjects'];
    accessToken = json['access_token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> result = <String, dynamic>{};
    result['name'] = name;
    result['email'] = email;
    result['password'] = password;
    result['mobile'] = mobile;
    result['country'] = country;
    result['state'] = state;
    result['city'] = city;
    result['university_name'] = universityName;
    result['college_name'] = collegeName;
    result['preferred_language'] = preferredLanguage;
    result['other_information'] = otherInformation;
    result['stream_uuid'] = streamUuid;
    result['subjects'] = subjects;
    result['access_token'] = accessToken;
    return result;
  }
}
