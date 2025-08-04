class ChangePwParams {
  final String email;
  final String oldPassword;
  final String newPasssowrd;
  ChangePwParams({
    required this.email,
    required this.oldPassword,
    required this.newPasssowrd,
  });

  Map<String, dynamic> toMap() => {
        "email": email,
        "oldPassword": oldPassword,
        "newPasssowrd": newPasssowrd,
      };
}
