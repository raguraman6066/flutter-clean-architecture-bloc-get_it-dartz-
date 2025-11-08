import 'package:cleanarchi/core/failures_successes/failures.dart';
import 'package:cleanarchi/features/show_news/domain/entities/news_info.dart';
import 'package:dartz/dartz.dart';

abstract class FetchRepo {
  Future<Either<Failure, List<NewsInfo>>> fetchNews(String? searchText);
}
