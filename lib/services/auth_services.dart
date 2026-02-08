import 'package:hive_flutter/hive_flutter.dart';

class AuthService {
  static const String _userBoxName = 'userBox';

  Future<Box> get _box async => await Hive.openBox(_userBoxName);

  Future<bool> signUp(
    String email,
    String password,
    String name,
    String answer,
  ) async {
    final box = await _box;
    if (box.containsKey(email)) return false;

    await box.put(email, {
      'password': password,
      'name': name,
      'securityAnswer': answer.toLowerCase().trim(),
      'joinDate': DateTime.now().toIso8601String(),
    });
    return true;
  }

  Future<String?> login(String email, String password) async {
    final box = await _box;
    final userData = box.get(email);

    if (userData != null && userData['password'] == password) {
      await box.put('active_user', email);
      return userData['name'];
    }
    return null;
  }

  Future<void> logout() async {
    final box = await _box;
    await box.delete('active_user');
  }

  Future<bool> resetPassword(String text, String text2, String text3) async {
    return false;
  }
}
