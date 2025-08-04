class DiaryListFilter {
  final String userid;
  final String appointment;

  DiaryListFilter({
    required this.userid,
    required this.appointment,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      "userid": userid,
      "appoint": appointment,
    };
  }
}
