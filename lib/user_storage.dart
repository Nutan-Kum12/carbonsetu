import 'package:shared_preferences/shared_preferences.dart';

class UserStorage {
  static const String _userIdKey = 'user_id';
  static const String _tokenKey = 'token';
  static const String _workerIdKey = 'worker_id';
  static const String _workerNameKey = 'worker_name';
  static const String _workerEmailKey = 'worker_email';
  static const String _companyNameKey = 'company_name';

  // Store user data after successful login
  static Future<void> storeUserData({
    required String userId,
    String? token,
    String? workerId,
    String? workerName,
    String? workerEmail,
    String? companyName,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userIdKey, userId);
    if (token != null) await prefs.setString(_tokenKey, token);
    if (workerId != null) await prefs.setString(_workerIdKey, workerId);
    if (workerName != null) await prefs.setString(_workerNameKey, workerName);
    if (workerEmail != null) await prefs.setString(_workerEmailKey, workerEmail);
    if (companyName != null) await prefs.setString(_companyNameKey, companyName);
  }

  // Get stored user ID
  static Future<String?> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_userIdKey);
  }

  // Get stored token
  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  // Get stored worker ID
  static Future<String?> getWorkerId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_workerIdKey);
  }

  // Get stored worker name
  static Future<String?> getWorkerName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_workerNameKey);
  }

  // Get stored worker email
  static Future<String?> getWorkerEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_workerEmailKey);
  }

  // Get stored company name
  static Future<String?> getCompanyName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_companyNameKey);
  }

  // Check if user is logged in
  static Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }

  // Clear user data (for logout)
  static Future<void> clearUserData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userIdKey);
    await prefs.remove(_tokenKey);
    await prefs.remove(_workerIdKey);
    await prefs.remove(_workerNameKey);
    await prefs.remove(_workerEmailKey);
    await prefs.remove(_companyNameKey);
  }
}
