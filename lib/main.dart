import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

// Exercise screens
import 'exercises/ex1.dart';
import 'exercises/ex2.dart';
import 'exercises/ex3.dart';
import 'exercises/ex4.dart';
import 'exercises/ex5.dart';
import 'exercises/ex6.dart';
import 'exercises/ex7.dart';
import 'exercises/ex8.dart';
import 'exercises/ex9.dart';
import 'exercises/ex10.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Initialize Firebase (hybrid project uses Firebase for ex3/ex4/ex5)
  try {
    await Firebase.initializeApp();
  } catch (e) {
    // If Firebase is not configured yet, we still allow UI screens to run.
    debugPrint('Firebase initialize error (safe to ignore if not configured): $e');
  }
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab9 Hybrid Exercises',
      debugShowCheckedModeBanner: false,
      home: HomeMenu(),
    );
  }
}

class HomeMenu extends StatelessWidget {
  final List<Map<String, dynamic>> tasks = [
    {'title': 'Ex1 — Sign In (UI)', 'page': Ex1()},
    {'title': 'Ex2 — Sign Up (UI)', 'page': Ex2()},
    {'title': 'Ex3 — Firebase Sign Up', 'page': Ex3()},
    {'title': 'Ex4 — Firebase Sign In', 'page': Ex4()},
    {'title': 'Ex5 — Reset Password (Firebase)', 'page': Ex5()},
    {'title': 'Ex6 — Home Screen (UI)', 'page': Ex6()},
    {'title': 'Ex7 — Profile Update (Firebase optional)', 'page': Ex7()},
    {'title': 'Ex8 — Custom Button Demo', 'page': Ex8()},
    {'title': 'Ex9 — Loading Indicator Demo', 'page': Ex9()},
    {'title': 'Ex10 — Validation & Polish', 'page': Ex10()},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lab9 — Exercises (Hybrid)')),
      body: ListView.separated(
        itemCount: tasks.length,
        separatorBuilder: (_, __) => Divider(height: 1),
        itemBuilder: (context, i) {
          return ListTile(
            title: Text(tasks[i]['title']),
            trailing: Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => tasks[i]['page']),
            ),
          );
        },
      ),
    );
  }
}
