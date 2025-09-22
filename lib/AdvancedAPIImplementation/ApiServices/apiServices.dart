import 'package:dio/dio.dart';

mixin ApiClient {
  static const String baseUrl = "https://fingod.in/wp-json/";

  final Dio _dio = Dio(BaseOptions(baseUrl: baseUrl));

  Future<Response> get(String endpoint) async {
    try {
      final response = await _dio.get(endpoint);

      print("Request Url: ${response.realUri}");
      print("Response Status Code: ${response.statusCode}");
      print("Response Body: ${response.data}");

      return response;
    } on DioError catch (e) {
      print("Failed to load data");

      if (e.response != null) {
        print("Error response status code: ${e.response?.statusCode}");
      }
    }
    throw Exception('Failed to load Data');
  }

  Future<Response> post(
    String endpoint,
    Map<String, dynamic> requestBody,
  ) async {
    try {
      final response = await _dio.post(endpoint,data: requestBody);

      print("Request Url: ${response.realUri}");
      print("Response Status Code: ${response.statusCode}");
      print("Response Body: ${response.data}");

      return response;
    } on DioError catch (e) {
      print("Failed to load data");

      if (e.response != null) {
        print("Error response status code: ${e.response?.statusCode}");
      }
    }
    throw Exception('Failed to load Data');
  }
}
