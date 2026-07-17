import 'package:flutter/material.dart';
import 'package:login_ui/database/local/localdp.dart';
import 'package:login_ui/screens/home.dart';
import 'package:login_ui/screens/signin.dart';
import 'package:login_ui/screens/singup.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'screens/signin.dart';

Future<bool> isLoggedIn() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('token') != null;
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
     localdp dp = localdp.getInstance;
    return MaterialApp(
      debugShowCheckedModeBanner: false,


      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home:  const home(),

    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(




    );
  }
}
