import 'package:shared_preferences/shared_preferences.dart';

class LocalStoregeServices {
  Future<void> saveData(String name, {String email = ''}) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('ls_username', name);
    if (email.isNotEmpty) {
      await prefs.setString('ls_email', email);
    }
  }

  Future<String> getData() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('ls_username') ?? 'Misafir';
  }

  Future<String> getEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('ls_email') ?? '';
  }

  Future<void> clearData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('ls_username');
    await prefs.remove('ls_email');
  }
}
