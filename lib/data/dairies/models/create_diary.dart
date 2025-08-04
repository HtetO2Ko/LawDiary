class CreateDiaryParams {
  final String userid;
  final String previousdate;
  final String causenum;
  final String casetype;
  final String clientname;
  final Map<String, dynamic> todo;
  final Map<String, dynamic> action;
  final Map<String, dynamic> casedocfile;
  final String appointment;

  CreateDiaryParams({
    required this.userid,
    required this.previousdate,
    required this.causenum,
    required this.casetype,
    required this.clientname,
    required this.todo,
    required this.action,
    required this.casedocfile,
    required this.appointment,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      "userid": userid,
      "previousdate": previousdate,
      "causenum": causenum,
      "casetype": casetype,
      "clientname": clientname,
      "todo": todo,
      "action": action,
      "casedocfile": casedocfile,
      "appointment": appointment,
    };
  }
}
