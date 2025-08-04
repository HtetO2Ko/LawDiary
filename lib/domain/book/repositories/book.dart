import 'package:dartz/dartz.dart';

abstract class BookRepository {
  Future<Either> getBookList();
  Future<Either> createBook(Map<String, dynamic> parmas);
  Future<Either> updateBook(Map<String, dynamic> parmas);
  Future<Either> deleteBook(String id);
}
