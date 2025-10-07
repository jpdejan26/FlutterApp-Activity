import 'package:flutter/material.dart';

// Task 8: Add a date picker and time picker to a form

class DateTimePickerRow extends StatefulWidget {
  const DateTimePickerRow({super.key});

  @override
  State<DateTimePickerRow> createState() => _DateTimePickerRowState();
}

class _DateTimePickerRowState extends State<DateTimePickerRow> {
  DateTime? _date;
  TimeOfDay? _time;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const Text('9) Date & Time Picker'),
        Row(children: <Widget>[
          Expanded(
            child: OutlinedButton(
              onPressed: () async {
                final DateTime now = DateTime.now();
                final DateTime? d = await showDatePicker(
                  context: context,
                  initialDate: _date ?? now,
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                );
                if (d != null) setState(() => _date = d);
              },
              child: Text(_date == null ? 'Pick Date' : _date!.toLocal().toString().split(' ').first),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: OutlinedButton(
              onPressed: () async {
                final TimeOfDay now = TimeOfDay.now();
                final TimeOfDay? t = await showTimePicker(context: context, initialTime: _time ?? now);
                if (t != null) setState(() => _time = t);
              },
              child: Text(_time == null ? 'Pick Time' : _time!.format(context)),
            ),
          ),
        ]),
      ],
    );
  }
}


