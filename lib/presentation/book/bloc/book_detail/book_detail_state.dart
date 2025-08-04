abstract class BookDetailState {}

class BookDetailInitial extends BookDetailState {}

class Loaded extends BookDetailState {}

class UpdateBookLoading extends BookDetailState {}

class UpdateBookSuccess extends BookDetailState {
  final Map<String, dynamic> diaryData;
  UpdateBookSuccess(this.diaryData);
}

class UpdateBookError extends BookDetailState {
  final String message;
  UpdateBookError(this.message);
}
