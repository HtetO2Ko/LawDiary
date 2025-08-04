import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:law_diary/common/helper/message/display_message.dart';
import 'package:law_diary/common/helper/navigation/app_navigation.dart';
import 'package:law_diary/domain/book/entities/book.dart';
import 'package:law_diary/domain/book/usecases/book.dart';
import 'package:law_diary/presentation/book/bloc/book/book_state.dart';
import 'package:law_diary/presentation/book/pages/book_detail.dart';
import 'package:law_diary/presentation/book/pages/create_book.dart';
import 'package:law_diary/service_locator.dart';

class BookCubit extends Cubit<BookState> {
  BookCubit() : super(BookListLoading());

  Future<void> getBookList() async {
    var returnedData = await sl<GetBookListUseCase>().call();
    returnedData.fold((error) {
      emit(FailureLoadBookList(errorMessage: error));
    }, (data) {
      emit(BookListLoaded(bookList: data));
    });
  }

  void deleteBook(BuildContext context, BookEntity book) async {
    var value = await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Are you sure you want to delete?'),
          content: Text(
            '${book.title}',
          ),
          actions: <Widget>[
            TextButton(
              style: TextButton.styleFrom(
                textStyle: TextStyle(color: Colors.black),
              ),
              child: const Text(
                'Cancel',
                style: TextStyle(color: Colors.black),
              ),
              onPressed: () {
                AppNavigator.pop(context);
              },
            ),
            TextButton(
              style: TextButton.styleFrom(
                textStyle: TextStyle(color: Colors.red),
              ),
              child: const Text(
                'Delete',
                style: TextStyle(color: Colors.red),
              ),
              onPressed: () {
                AppNavigator.pop(context, value: 'Delete');
              },
            ),
          ],
        );
      },
    );
    if (value == 'Delete') {
      emit(BookListLoading());
      var returnedData =
          await sl<DeleteBookUseCase>().call(params: book.bookid);
      returnedData.fold((error) {
        DisplayMessage.showSnackBar(error, false);
        getBookList();
      }, (data) {
        DisplayMessage.showSnackBar(data, true);
        getBookList();
      });
    }
  }

  void createBook(BuildContext context) async {
    var success = await AppNavigator.push(context, CreateBookPage());
    if (success != "null") {
      getBookList();
    }
  }

  void gotoDetail(BuildContext context, BookEntity book) async {
    var success = await AppNavigator.push(
      context,
      BookDetailPage(
        book: book,
      ),
    );
    if (success != "null") {
      getBookList();
    }
  }
}
