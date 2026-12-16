import 'package:supabase_flutter/supabase_flutter.dart';

class UserTable {
  final Supabase _supabase = Supabase.instance;

  Future<void> createUser(
    String name,
    String email,
    String about_me,
    String password,
  ) async {
    await _supabase.client.from('users').insert({
      'name': name,
      'email': email,
      'about_me': about_me,
      'password': password,
      'image': null,
    });
  }

  Future<void> updateUser( String name, String about_me, dynamic docs) async {
    await _supabase.client
        .from('users')
        .update({'name': name, 'about_me': about_me, 'image': null})
        .eq('id', docs.id);
  }
}
