import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class SessionStorage {
  static const _userKey    = 'user';
  static const _tokenKey   = 'token';
  static const _roleKey    = 'role';
  static const _payloadKey = 'payload'; // raw JSON string of full payload

  static Future<void> saveSession({
    required Map<String, dynamic> payload,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    // Store the entire payload as-is
    await prefs.setString(_payloadKey, jsonEncode(payload));

    // Keep individual fields for quick access (backward compatible)
    await prefs.setString(
      _userKey,
      jsonEncode({
        'emailId':  payload['emailId'],
        'name':     payload['name'],
        'userRole': payload['userRole'],
      }),
    );
    await prefs.setString(_tokenKey, payload['token'] ?? '');
    await prefs.setString(_roleKey,  payload['userRole'] ?? '');
  }

  /// Returns the full payload map, or null if not logged in.
  static Future<Map<String, dynamic>?> getPayload() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_payloadKey);
    if (raw == null) return null;
    return jsonDecode(raw) as Map<String, dynamic>;
  }

  static Future<String?> getToken() async =>
      (await SharedPreferences.getInstance()).getString(_tokenKey);

  static Future<String?> getRole() async =>
      (await SharedPreferences.getInstance()).getString(_roleKey);

  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userKey);
    await prefs.remove(_tokenKey);
    await prefs.remove(_roleKey);
    await prefs.remove(_payloadKey);
  }
}