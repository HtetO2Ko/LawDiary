class SigninReqParams {
  final String phone;
  final String password;
  final String deviceID;
  SigninReqParams({
    required this.phone,
    required this.password,
    required this.deviceID,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      "deviceID": deviceID,
      "phone": phone,
      "password": password,
    };
  }
}
