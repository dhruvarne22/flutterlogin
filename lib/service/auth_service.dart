import 'dart:convert';
import 'package:flutterlogin/constant/api_constant.dart';
import 'package:http/http.dart' as http;

import 'session_storage.dart';

class LoginResult {
  final bool success;
  final String? navLink;
  final String? message;
  LoginResult({required this.success, this.navLink, this.message});
}

class AuthService {
  static String _getNavLinkByRole(String? role) {
    switch (role) {
      case 'ADMIN':      return '/admin';
      case 'HR':         return '/hr';
      case 'SUPERVISOR': return '/supervisor';
      default:           return '/home';
    }
  }

  static Future<LoginResult> login(String userId, String password) async {
    try {
      final uri = Uri.parse(ApiConstants.loginUrl).replace(
        queryParameters: {'userId': userId, 'password': password},
      );

      final res = await http.get(uri);

      if (res.statusCode < 200 || res.statusCode >= 300) {
        return LoginResult(
          success: false,
          message: 'Server error (${res.statusCode})',
        );
      }

      final data = jsonDecode(res.body) as Map<String, dynamic>;

      if (data['status'] == 'SUCCESS' && data['payload'] is Map<String, dynamic>) {
        final payload = data['payload'] as Map<String, dynamic>;

        await SessionStorage.saveSession(payload: payload);

        return LoginResult(
          success: true,
          navLink: _getNavLinkByRole(payload['userRole'] as String?),
        );
      }

      return LoginResult(
        success: false,
        message: (data['message'] as String?) ?? 'Login failed',
      );
    } catch (e) {
      print(e);
      return LoginResult(success: false, message: 'Network error occurred');
    }
  }
}