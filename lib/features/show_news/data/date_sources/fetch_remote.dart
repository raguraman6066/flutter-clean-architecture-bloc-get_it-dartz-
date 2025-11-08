import 'package:cleanarchi/core/constants/strings.dart';
import 'package:cleanarchi/core/failures_successes/exception.dart';
import 'package:cleanarchi/core/service_locator.dart';
import 'package:cleanarchi/core/services/http_api_service.dart';
import 'package:cleanarchi/features/show_news/data/models/news_info_model.dart';

abstract class FetchRemote {
  Future<List<NewsInfoModel>> fetchNews(String? searchText);
}

class FetchFromRemoteImpl implements FetchRemote {
  APIService apiService = sl<APIService>();
  @override
  Future<List<NewsInfoModel>> fetchNews(String? searchText) async {
    try {
      Map<String, dynamic> data = await apiService.getData(
        searchText != null ? Strings.apiEverything : Strings.apiTopHeadlines,
        {
          'apiKey': Strings.apiKey,
          if (searchText == null) 'country': "us",
          if (searchText != null) 'q': searchText,
        },
      );

      List list = data['articles'];
      List<Map<String, dynamic>> mapList = [];
      for (int i = 0; i < list.length; i++) {
        Map<String, dynamic> map = list[i] as Map<String, dynamic>;
        mapList.add(map);
      }
      List<NewsInfoModel> news = [];
      for (int i = 0; i < mapList.length; i++) {
        NewsInfoModel newsInfoModel = NewsInfoModel.fromJson(mapList[i]);
        news.add(newsInfoModel);
      }
      return news;
    } catch (e) {
      throw FetchException(message: "Failed to get data");
    }
  }
}
