import 'package:supabase_flutter/supabase_flutter.dart';

class Users {
  String? id;
  String? email;
  String? name;
  String? aboutMe;
  String? image;

  Users({
    this.id,
    this.email,
    this.name,
    this.aboutMe,
    this.image,
  });

  factory Users.fromSupabase(User? user) {
    return Users(
      id: user?.id,
      email: user?.email,
      name: user?.userMetadata?['name'] as String?,
      aboutMe: user?.userMetadata?['about_me'] as String?,
      image: user?.userMetadata?['image'] as String?,
    );
  }
}