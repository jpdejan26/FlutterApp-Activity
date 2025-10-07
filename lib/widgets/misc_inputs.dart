import 'package:flutter/material.dart';

// Task 5: Create a form section with different input types
// Includes: TextField, Checkbox, and Switch

class MiscInputs extends StatefulWidget {
  const MiscInputs({super.key});

  @override
  State<MiscInputs> createState() => _MiscInputsState();
}

class _MiscInputsState extends State<MiscInputs> {
  bool _checked = false;
  bool _switched = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const Text('6) TextField, Checkbox, Switch'),
        const TextField(decoration: InputDecoration(labelText: 'Any text')),
        Row(children: <Widget>[
          Checkbox(value: _checked, onChanged: (bool? v) => setState(() => _checked = v ?? false)),
          const Text('Accept Terms'),
          const SizedBox(width: 16),
          const Text('Notifications'),
          Switch(value: _switched, onChanged: (bool v) => setState(() => _switched = v)),
        ]),
      ],
    );
  }
}


