import 'package:flutter/material.dart';
import 'package:inst_app/screens/auth_reg.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://tblulzdrsbtmhvaokwyw.supabase.co',
    publishableKey: 'sb_publishable_QTUlSLwcPeEERiQJNjd8TQ_QDjr7DxT',
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      initialRoute: '/',
      routes: {'/': (context) => AuthRegPage()},
    );
  }
}
