import 'package:cleanarchi/core/failures_successes/failures.dart';
import 'package:cleanarchi/core/service_locator.dart';
import 'package:cleanarchi/features/show_news/domain/entities/news_info.dart';
import 'package:cleanarchi/features/show_news/domain/repositories/fetch_repo_contract.dart';
import 'package:dartz/dartz.dart';

/**
 * 
 * Entities → Core data objects (immutable, pure Dart).

Repositories (Contracts/Interfaces) → Define what data operations are possible, without caring about how the data is fetched.

Use Cases → Define business actions that your app can perform using the entities and repositories.
 */

class FetchNewsUseCases {
  final FetchRepo fetchRepo = sl<FetchRepo>();
  Future<Either<Failure, List<NewsInfo>>> fetchNews(String? searchText) {
    //we do validation logics here
    /**
     * Example: 
     *  if (email.isEmpty || !email.contains('@')) {
      return Left(InvalidCredentialsFailure());
    }
    if (password.isEmpty || password.length < 6) {
      return Left(InvalidCredentialsFailure());
    }
     */
    return fetchRepo.fetchNews(searchText);
  }
}
