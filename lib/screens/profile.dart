import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfilePage extends StatefulWidget {
  const new({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final userId = Supabase.instance.client.auth.currentUser!.id;
  dynamic docs;
  // вывод пользователя по ID
  getUserById() async {
    var user = await Supabase.instance.client
        .from('users')
        .select()
        .eq('id', userId)
        .single();

        setState(() {
          docs = user;
        });
  }

  @override
  void initState() {
    getUserById();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              child: CircleAvatar(
                maxRadius: 50,
                // backgroundImage: NetworkImage('')
              ),
            ),

            Text(
              docs['name'],
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(docs['email'], style: TextStyle(fontSize: 15)),
            SizedBox(height: MediaQuery.of(context).size.height * 0.02),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.06,
              width: MediaQuery.of(context).size.width * 0.8,
              child: ElevatedButton(
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(
                    Colors.deepPurple[700],
                  ),
                  foregroundColor: WidgetStatePropertyAll(Colors.white),
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                onPressed: () {},
                child: Text('Редактировать профиль'),
              ),
            ),
            SizedBox(height: MediaQuery.of(context).size.height * 0.02),
            Expanded(
              child: Column(
                children: [
                  Container(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "    Мои публицкации",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  //// След элементы
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
