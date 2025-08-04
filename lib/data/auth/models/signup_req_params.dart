class SignUpReqParams {
  final String email;
  final String phone;
  final String name;
  final String profile;
  final String password;
  final String deviceID;
  SignUpReqParams({
    required this.email,
    required this.phone,
    required this.name,
    required this.profile,
    required this.password,
    required this.deviceID,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      "email": email,
      "phone": phone,
      "name": name,
      "profile": profile,
      "password": password,
      "deviceID": deviceID,
    };
  }
}
