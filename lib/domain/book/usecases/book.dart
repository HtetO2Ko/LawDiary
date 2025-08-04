import 'package:dartz/dartz.dart';
import 'package:law_diary/core/usecase/usecase.dart';
import 'package:law_diary/domain/book/repositories/book.dart';
import 'package:law_diary/service_locator.dart';

class GetBookListUseCase extends UseCase<Either, dynamic> {
  @override
  Future<Either> call({params}) async {
    return await sl<BookRepository>().getBookList();
  }
}

class CreateBookUseCase extends UseCase<Either, Map<String, dynamic>> {
  @override
  Future<Either> call({Map<String, dynamic>? params}) async {
    return await sl<BookRepository>().createBook(params!);
  }
}

class UpdateBookUseCase extends UseCase<Either, Map<String, dynamic>> {
  @override
  Future<Either> call({Map<String, dynamic>? params}) async {
    return await sl<BookRepository>().updateBook(params!);
  }
}

class DeleteBookUseCase extends UseCase<Either, String> {
  @override
  Future<Either> call({String? params}) async {
    return await sl<BookRepository>().deleteBook(params!);
  }
}
