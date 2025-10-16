import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../services/api_service.dart';

class AuthRepository {
  final ApiService _apiService = ApiService();
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<bool> login(String email, String password) async {
    try {
      final response = await _apiService.login(email, password);
      final token = response['data']['token'];
      await _storage.write(key: 'auth_token', value: token);
      return true;
    } catch (e) {
      rethrow;
    }
  }

  Future<void> changePassword(String oldPassword, String newPassword) async {
    await _apiService.changePassword(oldPassword, newPassword);
  }

  Future<void> logout() async {
    await _storage.delete(key: 'auth_token');
  }
}