class LoginModel {
  bool? success;
  String? message;
  Data? data;

  LoginModel({this.success, this.message, this.data});

  LoginModel.fromJson(Map<String, dynamic> json) {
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
  int? id;
  String? uuid;
  String? roleUuid;
  dynamic accessToken;
  String? name;
  dynamic username;
  String? mobile;
  dynamic countryCode;
  String? email;
  dynamic researchGate;
  dynamic googleScholar;
  dynamic linkedin;
  dynamic twitter;
  dynamic facebook;
  dynamic instagram;
  dynamic emailVerifiedAt;
  String? password;
  int? country;
  int? state;
  int? city;
  dynamic image;
  int? verify;
  int? status;
  int? loggedIn;
  int? passwordGenerated;
  dynamic collegeName;
  dynamic universityName;
  String? streamUuid;
  dynamic rememberToken;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;
  dynamic fullImagePath;

  Data({
    this.id,
    this.uuid,
    this.roleUuid,
    this.accessToken,
    this.name,
    this.username,
    this.mobile,
    this.countryCode,
    this.email,
    this.researchGate,
    this.googleScholar,
    this.linkedin,
    this.twitter,
    this.facebook,
    this.instagram,
    this.emailVerifiedAt,
    this.password,
    this.country,
    this.state,
    this.city,
    this.image,
    this.verify,
    this.status,
    this.loggedIn,
    this.passwordGenerated,
    this.collegeName,
    this.universityName,
    this.streamUuid,
    this.rememberToken,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.fullImagePath,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    uuid = json['uuid'];
    roleUuid = json['role_uuid'];
    accessToken = json['access_token'];
    name = json['name'];
    username = json['username'];
    mobile = json['mobile'];
    countryCode = json['country_code'];
    email = json['email'];
    researchGate = json['research_gate'];
    googleScholar = json['google_scholar'];
    linkedin = json['linkedin'];
    twitter = json['twitter'];
    facebook = json['facebook'];
    instagram = json['instagram'];
    emailVerifiedAt = json['email_verified_at'];
    password = json['password'];
    country = json['country'];
    state = json['state'];
    city = json['city'];
    image = json['image'];
    verify = json['verify'];
    status = json['status'];
    loggedIn = json['logged_in'];
    passwordGenerated = json['password_generated'];
    collegeName = json['college_name'];
    universityName = json['university_name'];
    streamUuid = json['stream_uuid'];
    rememberToken = json['remember_token'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    fullImagePath = json['full_image_path'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> result = <String, dynamic>{};
    result['id'] = id;
    result['uuid'] = uuid;
    result['role_uuid'] = roleUuid;
    result['access_token'] = accessToken;
    result['name'] = name;
    result['username'] = username;
    result['mobile'] = mobile;
    result['country_code'] = countryCode;
    result['email'] = email;
    result['research_gate'] = researchGate;
    result['google_scholar'] = googleScholar;
    result['linkedin'] = linkedin;
    result['twitter'] = twitter;
    result['facebook'] = facebook;
    result['instagram'] = instagram;
    result['email_verified_at'] = emailVerifiedAt;
    result['password'] = password;
    result['country'] = country;
    result['state'] = state;
    result['city'] = city;
    result['image'] = image;
    result['verify'] = verify;
    result['status'] = status;
    result['logged_in'] = loggedIn;
    result['password_generated'] = passwordGenerated;
    result['college_name'] = collegeName;
    result['university_name'] = universityName;
    result['stream_uuid'] = streamUuid;
    result['remember_token'] = rememberToken;
    result['created_at'] = createdAt;
    result['updated_at'] = updatedAt;
    result['deleted_at'] = deletedAt;
    result['full_image_path'] = fullImagePath;
    return result;
  }
}
