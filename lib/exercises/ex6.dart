import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'ex4.dart';

class Ex6 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    return Scaffold(
      appBar: AppBar(title: const Text('Ex6 — Home')),
      body: Center(
        child: Container(
          padding: EdgeInsets.all(20),
          constraints: BoxConstraints(maxWidth: 520),
          decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(12)),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text('Welcome', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(user?.email ?? 'Guest', style: TextStyle(fontSize: 18)),
            SizedBox(height: 12),
            ElevatedButton(
              onPressed: () async {
                await FirebaseAuth.instance.signOut();
                Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => Ex4()), (r) => false);
              },
              child: Text('Sign Out'),
            ),
          ]),
        ),
      ),
    );
  }
}
