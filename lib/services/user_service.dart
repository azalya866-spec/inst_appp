import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';

class UserService {
  final supabase = Supabase.instance.client;

  Future<Map<String, dynamic>> getCurrentUser() async {
    final userId = supabase.auth.currentUser!.id;
    final data = await supabase
        .from('users')
        .select()
        .eq('id', userId)
        .single();
    return data;
  }

  Future<void> updateProfile({
    required String name,
    required String aboutMe,
    File? newAvatar,
  }) async {
    final userId = supabase.auth.currentUser!.id;
    String? avatarUrl;

    if (newAvatar != null) {
      final fileName = 'avatar_${DateTime.now().millisecondsSinceEpoch}.jpg';
      final path = '$userId/$fileName';
      await supabase.storage.from('avatars').upload(path, newAvatar);
      avatarUrl = supabase.storage.from('avatars').getPublicUrl(path);
    }

    await supabase.from('users').update({
      'name': name,
      'about_me': aboutMe,
      if (avatarUrl != null) 'image': avatarUrl,
    }).eq('id', userId);
  }
}