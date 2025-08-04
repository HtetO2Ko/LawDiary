import 'package:dartz/dartz.dart';
import 'package:law_diary/common/helper/mapper/book.dart';
import 'package:law_diary/data/book/models/book.dart';
import 'package:law_diary/data/book/source/book_api_service.dart';
import 'package:law_diary/domain/book/repositories/book.dart';
import 'package:law_diary/service_locator.dart';

class BookRepositoryImpl extends BookRepository {
  @override
  Future<Either> getBookList() async {
    var data = await sl<BookApiService>().getBookList();
    return data.fold((error) {
      return Left(error);
    }, (data) {
      var diaries = List.from(data['data'])
          .map((item) => BookMapper.toEntity(BookModel.fromJson(item)))
          .toList();
      return Right(diaries);
    });
  }

  @override
  Future<Either> createBook(Map<String, dynamic> parmas) async {
    var data = await sl<BookApiService>().createBook(parmas);
    return data.fold((error) {
      return Left(error);
    }, (data) {
      return Right(data);
    });
  }

  @override
  Future<Either> updateBook(Map<String, dynamic> parmas) async {
    var data = await sl<BookApiService>().updateBook(parmas);
    return data.fold((error) {
      return Left(error);
    }, (data) {
      return Right(data);
    });
  }

  @override
  Future<Either> deleteBook(String id) async {
    var data = await sl<BookApiService>().deleteBook(id);
    return data.fold((error) {
      return Left(error);
    }, (data) {
      return Right(data);
    });
  }
}
