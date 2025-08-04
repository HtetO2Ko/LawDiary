class BookModel {
  final String? bookid;
  final String? userid;
  final String? title;
  final String? content;
  BookModel({
    required this.bookid,
    required this.userid,
    required this.title,
    required this.content,
  });

  factory BookModel.fromJson(Map<String, dynamic> json) {
    return BookModel(
      bookid: json["bookid"],
      userid: json["userid"],
      title: json["title"],
      content: json["content"],
    );
  }
}
