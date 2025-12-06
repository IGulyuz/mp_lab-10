import 'package:flutter/material.dart';

class Ex10 extends StatefulWidget {
  @override
  _Ex10State createState() => _Ex10State();
}

class _Ex10State extends State<Ex10> {
  final _formKey = GlobalKey<FormState>();
  final emailC = TextEditingController();
  final pwC = TextEditingController();
  bool submitted = false;

  String? _validateEmail(String? v) {
    if (v == null || v.isEmpty) return 'Email required';
    final re = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!re.hasMatch(v)) return 'Invalid email';
    return null;
  }

  String? _validatePw(String? v) {
    if (v == null || v.isEmpty) return 'Password required';
    if (v.length < 6) return 'At least 6 chars';
    if (!RegExp(r'[0-9]').hasMatch(v)) return 'Include a number';
    return null;
  }

  void _submit() {
    setState(() => submitted = true);
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Form valid — good job!')));
    }
  }

  @override
  void dispose() {
    emailC.dispose();
    pwC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dec = (String label) => InputDecoration(labelText: label, border: OutlineInputBorder());
    return Scaffold(
      appBar: AppBar(title: const Text('Ex10 — Validation & Polish')),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 480),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              autovalidateMode: submitted ? AutovalidateMode.onUserInteraction : AutovalidateMode.disabled,
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                TextFormField(controller: emailC, decoration: dec('Email'), validator: _validateEmail),
                SizedBox(height: 12),
                TextFormField(controller: pwC, decoration: dec('Password'), obscureText: true, validator: _validatePw),
                SizedBox(height: 16),
                ElevatedButton(onPressed: _submit, child: Text('Submit')),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
