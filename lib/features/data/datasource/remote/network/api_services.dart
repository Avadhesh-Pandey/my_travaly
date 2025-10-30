import 'package:dio/dio.dart';
import 'package:my_travaly/features/data/model/popular_stay_request.dart';
import 'package:my_travaly/features/data/model/search_auto_complete.dart';
import 'package:my_travaly/features/data/model/search_request.dart';

import 'api_interceptor.dart';

class ApiServices {
  final dio = setupDioWithInterceptor();
  // dio.interceptors.add(LogInterceptor(responseBody: false));


  Future<Response> getHotelsList(int page) async {
    final requestBody = PopularStayRequestBody().toJson();
    return await dio.post('https://api.mytravaly.com/public/v1/',data: requestBody);
  }

  Future<Response> searchHotels(String searchText) async {
    final autoComplete=SearchAutoComplete(inputText: searchText, limit: 10);
    final requestBody = SearchRequest(searchAutoComplete: autoComplete).toJson();
    return await dio.post('https://api.mytravaly.com/public/v1/',data: requestBody);
  }
}

Dio setupDioWithInterceptor() {
  var dio = Dio();

  dio.interceptors.add(CustomInterceptors());
  return dio;
}

