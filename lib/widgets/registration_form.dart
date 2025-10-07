import 'package:flutter/material.dart';
import '../models/registration_data.dart';
import '../services/validation_service.dart';

// Tasks 6,7:
// 6) Registration form with name, email, password, confirm password
// 7) Dropdown menu for selecting a user role

class RegistrationForm extends StatefulWidget {
  const RegistrationForm({super.key});

  @override
  State<RegistrationForm> createState() => _RegistrationFormState();
}

class _RegistrationFormState extends State<RegistrationForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _name = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _pass = TextEditingController();
  final TextEditingController _confirm = TextEditingController();
  final ValidationService _validation = const ValidationService();
  String _role = 'User';

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _pass.dispose();
    _confirm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const Text('7-8) Registration Form + Role Dropdown'),
        Form(
          key: _formKey,
          child: Column(children: <Widget>[
            TextFormField(controller: _name, decoration: const InputDecoration(labelText: 'Name'), validator: _validation.requiredField),
            TextFormField(controller: _email, decoration: const InputDecoration(labelText: 'Email'), validator: _validation.email),
            TextFormField(controller: _pass, decoration: const InputDecoration(labelText: 'Password'), obscureText: true, validator: _validation.requiredField),
            TextFormField(
              controller: _confirm,
              decoration: const InputDecoration(labelText: 'Confirm Password'),
              obscureText: true,
              validator: (String? v) => _validation.confirmPassword(v, _pass.text),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _role,
              decoration: const InputDecoration(labelText: 'Role'),
              items: const <DropdownMenuItem<String>>[
                DropdownMenuItem(value: 'Admin', child: Text('Admin')),
                DropdownMenuItem(value: 'User', child: Text('User')),
              ],
              onChanged: (String? v) => setState(() => _role = v ?? 'User'),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  final RegistrationData data = RegistrationData(
                    name: _name.text,
                    email: _email.text,
                    password: _pass.text,
                    role: _role,
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Registered: ${data.name} (${data.role})')),
                  );
                }
              },
              child: const Text('Register'),
            ),
          ]),
        ),
      ],
    );
  }
}


