import 'package:flutter/material.dart';
import '../widgets/username_capture.dart';
import '../widgets/login_form.dart';
import '../widgets/misc_inputs.dart';
import '../widgets/registration_form.dart';
import '../widgets/date_time_picker.dart';
import '../widgets/local_list.dart';

class FormsDemoScreen extends StatelessWidget {
  const FormsDemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Third Activity: Forms')),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            UsernameCapture(),
            Divider(height: 32),
            LoginForm(),
            Divider(height: 32),
            MiscInputs(),
            Divider(height: 32),
            RegistrationForm(),
            Divider(height: 32),
            DateTimePickerRow(),
            Divider(height: 32),
            LocalListSection(),
          ],
        ),
      ),
    );
  }
}


