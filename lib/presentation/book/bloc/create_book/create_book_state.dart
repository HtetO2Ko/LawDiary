abstract class CreateBookState {}

class CreateBookInitital extends CreateBookState {}

class CreateBookLoaded extends CreateBookState {}

class CreateBookLoading extends CreateBookState {}

class CreateBookSuccess extends CreateBookState {
  final Map<String, dynamic> diaryData;
  CreateBookSuccess(this.diaryData);
}

class CreateBookError extends CreateBookState {
  final String message;
  CreateBookError(this.message);
}
