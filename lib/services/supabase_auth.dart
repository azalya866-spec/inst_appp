import 'package:inst_app/services/user.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter/foundation.dart';
class SupabaseAuth {
  final supabase = Supabase.instance;

  Future<Users?> signIn(String email, String password) async {
    try {
      final res = await supabase.client.auth.signInWithPassword(
        email: email.trim(),
        password: password.trim(),
      );
      return Users.fromSupabase(res.user);
    } catch (e) {
      print('ОШИБКА ВХОДА: $e');
      return null;
    }
  }

  Future<Users?> signUp(String email, String password) async {
    try {
      final res = await supabase.client.auth.signUp(
        email: email.trim(),
        password: password.trim(),
      );
      final user = res.user;
      if (user == null) return null;

      // Создаём запись в таблице users
      await supabase.client.from('users').upsert({
        'id': user.id,
        'email': email.trim(),
        'name': email.split('@').first,
        'password': password.trim(),
        'about_me': '',
      });

      return Users.fromSupabase(user);
    } catch (e) {
      print('ОШИБКА РЕГИСТРАЦИИ: $e');
      return null;
    }
  }
}
 