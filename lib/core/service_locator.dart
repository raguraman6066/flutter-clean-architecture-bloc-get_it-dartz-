import 'package:cleanarchi/core/services/http_api_service.dart';
import 'package:cleanarchi/features/show_news/data/date_sources/fetch_remote.dart';
import 'package:cleanarchi/features/show_news/data/repositories/fetch_repo_impl.dart';
import 'package:cleanarchi/features/show_news/domain/repositories/fetch_repo_contract.dart';
import 'package:get_it/get_it.dart';

final GetIt sl = GetIt.instance;
void setUpServices() {
  sl.registerSingleton<APIService>(APIServiceImpl());
  sl.registerSingleton<FetchRemote>(FetchFromRemoteImpl());
  sl.registerSingleton<FetchRepo>(FetchRepoImpl());
}
