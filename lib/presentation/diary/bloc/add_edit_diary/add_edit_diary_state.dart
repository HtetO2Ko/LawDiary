abstract class AddEditDiaryState {}

class AddEditDiaryInitial extends AddEditDiaryState {}

class AddEditDiaryLoaded extends AddEditDiaryState {}

class AddEditDiaryLoading extends AddEditDiaryState {}

class AddEditDiarySuccess extends AddEditDiaryState {
  final Map<String, dynamic> diaryData;
  AddEditDiarySuccess(this.diaryData);
}

class AddEditDiaryError extends AddEditDiaryState {
  final String message;
  AddEditDiaryError(this.message);
}
