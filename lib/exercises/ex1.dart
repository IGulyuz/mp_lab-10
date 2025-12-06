import 'package:flutter/material.dart';

class Ex1 extends StatefulWidget {
  @override
  _Ex1State createState() => _Ex1State();
}

class _Ex1State extends State<Ex1> {
  final _formKey = GlobalKey<FormState>();
  final emailC = TextEditingController();
  final passC = TextEditingController();
  bool submitted = false;

  @override
  void dispose() {
    emailC.dispose();
    passC.dispose();
    super.dispose();
  }

  void _submit() {
    setState(() => submitted = true);
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Valid input — ready to connect to Firebase.')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ex1 — Sign In (UI)')),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              autovalidateMode: submitted ? AutovalidateMode.onUserInteraction : AutovalidateMode.disabled,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: emailC,
                    decoration: InputDecoration(labelText: 'Email', border: OutlineInputBorder()),
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) => (v == null || !v.contains('@')) ? 'Enter a valid email' : null,
                  ),
                  SizedBox(height: 12),
                  TextFormField(
                    controller: passC,
                    decoration: InputDecoration(labelText: 'Password', border: OutlineInputBorder()),
                    obscureText: true,
                    validator: (v) => (v == null || v.length < 6) ? 'Min 6 chars' : null,
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(onPressed: _submit, child: Text('Sign In')),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
