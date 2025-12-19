import 'dart:convert';
import 'package:core/core.dart';
import '../models/login_response.dart';

class AuthRepository {
  final HttpClient _httpClient;

  AuthRepository({required HttpClient httpClient}) : _httpClient = httpClient;

  Future<LoginResponse> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _httpClient.post(
        '/api/v1/auth/login',
        body: {
          'email': email,
          'password': password,
        },
      );

      final Map<String, dynamic> data = jsonDecode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return LoginResponse.fromJson(data);
      } else {
        return LoginResponse(
          success: false,
          message: data['message'] ?? 'Login failed',
        );
      }
    } catch (e) {
      return LoginResponse(
        success: false,
        message: 'An error occurred: $e',
      );
    }
  }
}
