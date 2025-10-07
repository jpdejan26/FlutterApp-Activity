import 'package:flutter/material.dart';
import '../services/local_list_service.dart';

// Tasks 9,10:
// 9) Controller usage is demonstrated where text is read on button press
// 10) Save data into a local list and display submitted inputs below

class LocalListSection extends StatefulWidget {
  const LocalListSection({super.key});

  @override
  State<LocalListSection> createState() => _LocalListSectionState();
}

class _LocalListSectionState extends State<LocalListSection> {
  final TextEditingController _ctrl = TextEditingController();
  final LocalListService _service = LocalListService();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const Text('10-11) Save to Local List'),
        Row(children: <Widget>[
          Expanded(
            child: TextField(
              controller: _ctrl,
              decoration: const InputDecoration(labelText: 'Item text'),
            ),
          ),
          const SizedBox(width: 8),
          ElevatedButton(
            onPressed: () {
              _service.add(_ctrl.text);
              _ctrl.clear();
              setState(() {});
            },
            child: const Text('Add'),
          ),
        ]),
        const SizedBox(height: 8),
        for (final item in _service.items) Text('- ${item.text}'),
      ],
    );
  }
}


