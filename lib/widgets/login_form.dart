import 'package:flutter/material.dart';
import '../services/validation_service.dart';

// Tasks 2,3,4:
// 2) Login form with email and password
// 3) Validation: email contains '@' and password not empty
// 4) Use GlobalKey<FormState> to manage validation/submission

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailCtrl = TextEditingController();
  final TextEditingController _passCtrl = TextEditingController();
  final ValidationService _validation = const ValidationService();

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const Text('2-5) Login Form with Validation'),
        Form(
          key: _formKey,
          child: Column(children: <Widget>[
            TextFormField(
              controller: _emailCtrl,
              decoration: const InputDecoration(labelText: 'Email'),
              validator: _validation.email,
            ),
            TextFormField(
              controller: _passCtrl,
              decoration: const InputDecoration(labelText: 'Password'),
              obscureText: true,
              validator: _validation.requiredField,
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Login submitted')),
                  );
                }
              },
              child: const Text('Submit'),
            ),
          ]),
        ),
      ],
    );
  }
}


