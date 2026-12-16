import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';

class PostService {
  final supabase = Supabase.instance.client;

  // Все посты для ленты (с именем и аватаром автора)
  Future<List<Map<String, dynamic>>> getFeedPosts() async {
    final data = await supabase
        .from('news')
        .select('*, users(name, image)')
        .order('created_at', ascending: false);
    return List<Map<String, dynamic>>.from(data);
  }

  // Посты конкретного пользователя (для профиля)
  Future<List<Map<String, dynamic>>> getUserPosts(String userId) async {
    final data = await supabase
        .from('news')
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: false);
    return List<Map<String, dynamic>>.from(data);
  }

  // Создать пост
  Future<void> createPost({
    required String title,
    required String description,
    required File imageFile,
  }) async {
    final userId = supabase.auth.currentUser!.id;
    final fileName = '${DateTime.now().millisecondsSinceEpoch}.jpg';
    final path = '$userId/$fileName';

    await supabase.storage.from('posts').upload(path, imageFile);
    final imageUrl = supabase.storage.from('posts').getPublicUrl(path);

    await supabase.from('news').insert({
      'user_id': userId,
      'title': title,
      'description': description,
      'image': imageUrl,
    });
  }
}