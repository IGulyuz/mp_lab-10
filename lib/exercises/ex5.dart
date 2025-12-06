import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Ex5 extends StatefulWidget {
  @override
  _Ex5State createState() => _Ex5State();
}

class _Ex5State extends State<Ex5> {
  final emailC = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool loading = false;

  @override
  void dispose() {
    emailC.dispose();
    super.dispose();
  }

  Future<void> _sendReset() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => loading = true);
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: emailC.text.trim());
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Reset email sent')));
    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: ${e.message}')));
    } finally {
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ex5 — Reset Password')),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                TextFormField(controller: emailC, decoration: InputDecoration(labelText: 'Email', border: OutlineInputBorder()), validator: (v) => (v == null || !v.contains('@')) ? 'Enter valid email' : null),
                SizedBox(height: 16),
                ElevatedButton(onPressed: loading ? null : _sendReset, child: loading ? CircularProgressIndicator(color: Colors.white) : Text('Send Reset Email')),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
