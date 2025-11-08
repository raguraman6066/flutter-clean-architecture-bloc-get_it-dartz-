import 'package:cleanarchi/features/show_news/domain/entities/news_info.dart';

class NewsInfoModel extends NewsInfo {
  NewsInfoModel({
    String? title,
    String? author,
    String? imageUrl,
    String? content,
    String? dateTime,
  }) : super(
         title: title,
         author: author,
         imageUrl: imageUrl,
         content: author,
         dateTime: _getDateTime(dateTime), //string to datetime.
       );
  static DateTime _getDateTime(String? dateTime) {
    if (dateTime == null) {
      return DateTime.now();
    } else {
      DateTime? dateTimeFormat = DateTime.tryParse(dateTime);
      if (dateTimeFormat == null) {
        return DateTime.now();
      } else {
        return dateTimeFormat;
      }
    }
  }

  factory NewsInfoModel.fromJson(Map<String, dynamic> map) {
    //singleton(factory method) - creating one instance, return the same instance..again.
    //without creating instance every time white calling.
    return NewsInfoModel(
      title: map['title'],
      author: map['author'],
      imageUrl: map['urlToImage'],
      content: map['content'],
      dateTime: map['publishedAt'],
    );
  }
}
