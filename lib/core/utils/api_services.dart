import 'package:dio/dio.dart';

class ApiServices {
  final Dio _dio;
  final String baseUrl = "https://www.googleapis.com/books/v1/";
  ApiServices(this._dio);

  Future<Map<String, dynamic>> get({required String endPoint}) async {
    var res = await _dio.get('$baseUrl$endPoint');

    return res.data;
  }
}
