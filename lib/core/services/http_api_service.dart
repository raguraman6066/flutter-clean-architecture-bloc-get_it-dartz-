import 'dart:convert';

import 'package:http/http.dart' as http;

abstract class APIService {
  Future<Map<String, dynamic>> getData(
    String url,
    Map<String, dynamic> queryParams,
  );
}

class APIServiceImpl implements APIService {
  @override
  Future<Map<String, dynamic>> getData(
    String url,
    Map<String, dynamic> queryParams,
  ) async {
    final http.Response response = await http.get(
      Uri.parse(url).replace(queryParameters: queryParams),
    );
    if (response.statusCode == 200) {
      return json.decode(response.body) as Map<String, dynamic>;
    } else {
      throw Exception("Status code:" + response.statusCode.toString());
    }
  }
}
