import 'package:dio/dio.dart';
import '../models/user_model.dart';

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: "https://reqres.in/api/",
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {
        "x-api-key": "reqres-free-v1", // ✅ Add it here
      },
    ),
  );
  Future<UserResponse> getUsers(int page) async {
    try {
      print("➡️ Final URL: ${_dio.options.baseUrl}users?page=$page");
      print("➡️ Headers: ${_dio.options.headers}");

      final response = await _dio.get(
        "users",
        queryParameters: {"page": page},
      );

      print("⬅️ Response status: ${response.statusCode}");
      print("⬅️ Response data: ${response.data}");

      if (response.statusCode == 200) {
        return UserResponse.fromJson(response.data);
      } else {
        throw Exception("Failed with status: ${response.statusCode}");
      }
    } on DioException catch (e) {
      throw Exception("Dio Error: ${e.message}");
    } catch (e) {
      throw Exception("Unexpected Error: $e");
    }
  }


}
