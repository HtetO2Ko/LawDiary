import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:law_diary/common/constants/api_url.dart';
import 'package:law_diary/core/network/dio_client.dart';
import 'package:law_diary/domain/auth/usecases/userdata.dart';
import 'package:law_diary/service_locator.dart';

abstract class BookApiService {
  Future<Either> getBookList();
  Future<Either> createBook(Map<String, dynamic> createBook);
  Future<Either> updateBook(Map<String, dynamic> updateBook);
  Future<Either> deleteBook(String id);
}

class BookApiServiceImpl extends BookApiService {
  @override
  Future<Either> getBookList() async {
    final Map<String, dynamic> userData = await sl<UserDataUseCase>().call();

    try {
      var response = await sl<DioClient>().get(
        ApiUrl.getAllBooks + userData['userid'],
      );

      return Right(response.data);
    } on DioException catch (e) {
      return Left(e.response!.data['message']);
    }
  }

  @override
  Future<Either> createBook(Map<String, dynamic> createBook) async {
    try {
      var response = await sl<DioClient>().post(
        ApiUrl.createBook,
        data: createBook,
      );

      return Right(response.data);
    } on DioException catch (e) {
      return Left(e.response!.data['message']);
    }
  }

  @override
  Future<Either> updateBook(Map<String, dynamic> updateBook) async {
    try {
      Map<String, dynamic> newUpdateBook = {
        "userid": updateBook['userid'],
        "title": updateBook['title'],
        "content": updateBook['content'],
      };
      var response = await sl<DioClient>().put(
        ApiUrl.updatebook + updateBook['bookID'],
        data: newUpdateBook,
      );

      return Right(response.data);
    } on DioException catch (e) {
      return Left(e.response!.data['message']);
    }
  }

  @override
  Future<Either> deleteBook(String id) async {
    try {
      var response = await sl<DioClient>().delete(
        "${ApiUrl.deletebook}$id",
      );

      return Right(response['message']);
    } on DioException catch (e) {
      return Left(e.response!.data['message']);
    }
  }
}
