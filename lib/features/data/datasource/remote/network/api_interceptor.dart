import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

class CustomInterceptors extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {

    options.headers['authtoken'] = '71523fdd8d26f585315b4233e39d9263';
    options.headers['visitortoken'] = 'edee-7e08-1eac-eee7-7a82-3df5-1e26-aace';
    debugPrint('REQUEST[${options.method}] => PATH: ${options.path}, \n headers: ${options.headers}');
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    debugPrint('RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}');
    super.onResponse(response, handler);
  }

  @override
  Future onError(DioException err, ErrorInterceptorHandler handler) async {
    debugPrint('ERROR[${err.response?.statusCode}] => PATH: ${err.requestOptions.path}');
    super.onError(err, handler);
  }
}