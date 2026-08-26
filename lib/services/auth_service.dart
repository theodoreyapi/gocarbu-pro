import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:gocarbupro/constants/api_url.dart';
import 'package:gocarbupro/models/auth_model.dart';

class AuthService {
  static Future<LoginResponse> login({
    required String email,
    required String password,
    required String type,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(ApiUrls.postLogin),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'password': password, 'type': type}),
      );

      final decoded = jsonDecode(response.body);
      return LoginResponse.fromJson(decoded);
    } catch (e) {
      return LoginResponse(
        success: false,
        message: "Erreur de connexion : ${e.toString()}",
      );
    }
  }

  static Future<BaseResponse> forgotPassword({
    required String email,
    required String type,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(ApiUrls.postForgotPassword),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'type': type}),
      );

      final decoded = jsonDecode(response.body);
      return BaseResponse(
        success: response.statusCode == 200,
        message: decoded['message'] ?? "Une erreur est survenue",
      );
    } catch (e) {
      return BaseResponse(success: false, message: "Erreur : ${e.toString()}");
    }
  }

  static Future<BaseResponse> verifyOtp({
    required String email,
    required String otp,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(ApiUrls.postVerifyOtp),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'otp': otp}),
      );

      final decoded = jsonDecode(response.body);
      return BaseResponse(
        success: response.statusCode == 200,
        message: decoded['message'] ?? "Une erreur est survenue",
      );
    } catch (e) {
      return BaseResponse(success: false, message: "Erreur : ${e.toString()}");
    }
  }

  static Future<BaseResponse> resetPassword({
    required String email,
    required String password,
    required String passwordConfirmation,
    required String type,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(ApiUrls.postResetPassword),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password': password,
          'password_confirmation': passwordConfirmation,
          'type': type,
        }),
      );

      final decoded = jsonDecode(response.body);
      return BaseResponse(
        success: response.statusCode == 200,
        message: decoded['message'] ?? "Une erreur est survenue",
      );
    } catch (e) {
      return BaseResponse(success: false, message: "Erreur : ${e.toString()}");
    }
  }
}
