import 'dart:convert';

import 'package:demoapp/AdvancedAPIImplementation/ModelClasses/studentRegistartionMC.dart';
import 'package:dio/dio.dart';

import 'apiServices.dart';

class endpointApiClient with ApiClient {
  final Dio _dio = Dio(BaseOptions(baseUrl: ApiClient.baseUrl));
  String? token;

  Future<StudentRegistration> studentRegistration(
    String? userName,
    String? email,
    String? password,
    String? firstName,
    String? lastName,
  ) async {
    final endpoint = 'fingod-lms/v1/register';

    final Map<String, dynamic> payload = {
      "username": userName,
      "email": email,
      "password": password,
      "first_name": firstName,
      "last_name": lastName,
    };

    String rawPayload = jsonEncode(payload);
    print("Sending Payload: ${rawPayload}");

    try {
      final response = await _dio.post(endpoint, data: payload);

      if (response.statusCode == 200) {
        print("response body : ${response.data}");

        // return StudentRegistration.fromJson(jsonDecode(response.data));
        return StudentRegistration.fromJson(response.data);
      } else {
        throw Exception('Unexpected Data Formate');
      }
    } on DioError catch (e) {
      if (e.response != null) {
        print("Error Code: $e");
      }
    }

    throw Exception('Dio Error Occured');
  }
}
