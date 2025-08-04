import 'package:law_diary/data/book/models/book.dart';
import 'package:law_diary/domain/book/entities/book.dart';

class BookMapper {
  static BookEntity toEntity(BookModel diary) {
    return BookEntity(
      bookid: diary.bookid,
      userid: diary.userid,
      title: diary.title,
      content: diary.content,
    );
  }
}
