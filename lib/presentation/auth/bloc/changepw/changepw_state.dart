abstract class ChangePWState {}

class Initital extends ChangePWState {}

class PageReload extends ChangePWState {}

class ChangePwError extends ChangePWState {
  final String errorMessage;
  ChangePwError({required this.errorMessage});
}

class ChangePwSuccess extends ChangePWState {}
