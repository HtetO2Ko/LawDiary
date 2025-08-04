import 'package:law_diary/domain/book/entities/book.dart';

abstract class BookState {}

class BookListLoading extends BookState {}

class BookListLoaded extends BookState {
  List<BookEntity> bookList;
  BookListLoaded({required this.bookList});
}

class FailureLoadBookList extends BookState {
  final String errorMessage;
  FailureLoadBookList({required this.errorMessage});
}