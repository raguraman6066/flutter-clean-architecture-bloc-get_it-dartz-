import 'package:cleanarchi/core/failures_successes/exception.dart';
import 'package:cleanarchi/core/failures_successes/failures.dart';
import 'package:cleanarchi/core/service_locator.dart';
import 'package:cleanarchi/features/show_news/data/date_sources/fetch_remote.dart';
import 'package:cleanarchi/features/show_news/domain/entities/news_info.dart';
import 'package:cleanarchi/features/show_news/domain/repositories/fetch_repo_contract.dart';
import 'package:dartz/dartz.dart';

class FetchRepoImpl implements FetchRepo {
  final FetchRemote fetchRemote = sl<FetchRemote>();
  @override
  Future<Either<Failure, List<NewsInfo>>> fetchNews(String? searchText) async {
    try {
      return Right(await fetchRemote.fetchNews(searchText));
    } on FetchException catch (e) {
      return Left(FetchFailure(message: e.message));
    }
  }
}
