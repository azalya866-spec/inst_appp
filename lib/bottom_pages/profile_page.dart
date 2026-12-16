import 'package:flutter/material.dart';
import '../../services/post_service.dart';
import '../../services/user_service.dart';
import '../screens/edit_profile.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final UserService _userService = UserService();
  final PostService _postService = PostService();
  Map<String, dynamic>? _user;
  List<Map<String, dynamic>> _posts = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _loading = true);
    try {
      final user = await _userService.getCurrentUser();
      final posts = await _postService.getUserPosts(user['id']);
      setState(() {
        _user = user;
        _posts = posts;
      });
    } catch (e) {
      debugPrint('Ошибка: $e');
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return const Center(child: CircularProgressIndicator());
    if (_user == null) return const Center(child: Text('Профиль не найден'));

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 16),
            CircleAvatar(
              radius: 50,
              backgroundImage: _user!['image'] != null
                  ? NetworkImage(_user!['image'])
                  : null,
              child: _user!['image'] == null
                  ? const Icon(Icons.person, size: 50)
                  : null,
            ),
            const SizedBox(height: 8),
            Text(_user!['name'] ?? 'Имя не указано',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Text(_user!['about_me'] ?? ''),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const EditProfilePage()),
                );
                if (result == true) _loadData();
              },
              child: const Text('Редактировать профиль'),
            ),
            const SizedBox(height: 16),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.all(8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 4,
                mainAxisSpacing: 4,
              ),
              itemCount: _posts.length,
              itemBuilder: (context, index) {
                return Image.network(
                  _posts[index]['image'],
                  fit: BoxFit.cover,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}