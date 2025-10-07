import 'package:flutter/material.dart';

// Individual screens for each task distributed across the app

// Task 1: Customer Information Screen
class CustomerInfoScreen extends StatefulWidget {
  const CustomerInfoScreen({super.key});

  @override
  State<CustomerInfoScreen> createState() => _CustomerInfoScreenState();
}

class _CustomerInfoScreenState extends State<CustomerInfoScreen> {
  final TextEditingController _nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Customer Information')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Task 1: Customer Information',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Simple form with TextFormField for entering customer name'),
            const SizedBox(height: 20),
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Customer Name',
                border: OutlineInputBorder(),
                hintText: 'Enter your full name',
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Customer information saved!')),
                  );
                },
                child: const Text('Save Information'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }
}

// Task 8: Rental Period Screen
class RentalPeriodScreen extends StatefulWidget {
  const RentalPeriodScreen({super.key});

  @override
  State<RentalPeriodScreen> createState() => _RentalPeriodScreenState();
}

class _RentalPeriodScreenState extends State<RentalPeriodScreen> {
  DateTime _pickupDate = DateTime.now();
  DateTime _returnDate = DateTime.now().add(const Duration(days: 1));
  TimeOfDay _pickupTime = const TimeOfDay(hour: 10, minute: 0);
  TimeOfDay _returnTime = const TimeOfDay(hour: 10, minute: 0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rental Period')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Task 8: Date & Time Pickers',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Date picker and time picker for rental period'),
            const SizedBox(height: 20),
            
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    ListTile(
                      title: Text('Pickup: ${_pickupDate.day}/${_pickupDate.month}/${_pickupDate.year}'),
                      subtitle: Text('Time: ${_pickupTime.format(context)}'),
                      trailing: const Icon(Icons.calendar_today),
                      onTap: () async {
                        final DateTime? picked = await showDatePicker(
                          context: context,
                          initialDate: _pickupDate,
                          firstDate: DateTime.now(),
                          lastDate: DateTime.now().add(const Duration(days: 365)),
                        );
                        if (picked != null) {
                          setState(() => _pickupDate = picked);
                        }
                      },
                    ),
                    const Divider(),
                    ListTile(
                      title: Text('Return: ${_returnDate.day}/${_returnDate.month}/${_returnDate.year}'),
                      subtitle: Text('Time: ${_returnTime.format(context)}'),
                      trailing: const Icon(Icons.calendar_today),
                      onTap: () async {
                        final DateTime? picked = await showDatePicker(
                          context: context,
                          initialDate: _returnDate,
                          firstDate: _pickupDate,
                          lastDate: DateTime.now().add(const Duration(days: 365)),
                        );
                        if (picked != null) {
                          setState(() => _returnDate = picked);
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Task 7: Car Selection Screen
class CarSelectionScreen extends StatefulWidget {
  const CarSelectionScreen({super.key});

  @override
  State<CarSelectionScreen> createState() => _CarSelectionScreenState();
}

class _CarSelectionScreenState extends State<CarSelectionScreen> {
  String _selectedCarType = 'Economy';
  final List<String> _carTypes = [
    'Economy',
    'Compact',
    'Mid-size',
    'Full-size',
    'SUV',
    'Luxury',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Car Selection')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Task 7: Dropdown Menu',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Dropdown menu to select car type'),
            const SizedBox(height: 20),
            
            DropdownButtonFormField<String>(
              value: _selectedCarType,
              decoration: const InputDecoration(
                labelText: 'Car Type',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.directions_car),
              ),
              items: _carTypes.map((String carType) {
                return DropdownMenuItem<String>(
                  value: carType,
                  child: Text(carType),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  _selectedCarType = newValue!;
                });
              },
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text('Selected: $_selectedCarType'),
            ),
          ],
        ),
      ),
    );
  }
}

// Task 5: Additional Services Screen
class AdditionalServicesScreen extends StatefulWidget {
  const AdditionalServicesScreen({super.key});

  @override
  State<AdditionalServicesScreen> createState() => _AdditionalServicesScreenState();
}

class _AdditionalServicesScreenState extends State<AdditionalServicesScreen> {
  final TextEditingController _textController = TextEditingController();
  bool _insurance = false;
  bool _gpsNavigation = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Additional Services')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Task 5: Various Input Types',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Various input types: TextField, Checkbox, and Switch'),
            const SizedBox(height: 20),
            
            TextField(
              controller: _textController,
              decoration: const InputDecoration(
                labelText: 'Special Requests',
                border: OutlineInputBorder(),
                hintText: 'Any special requirements?',
              ),
            ),
            const SizedBox(height: 12),
            CheckboxListTile(
              title: const Text('Insurance Coverage'),
              subtitle: const Text('Add comprehensive insurance (\₱20/day)'),
              value: _insurance,
              onChanged: (value) {
                setState(() {
                  _insurance = value ?? false;
                });
              },
            ),
            SwitchListTile(
              title: const Text('GPS Navigation'),
              subtitle: const Text('Include GPS navigation system (\₱25/day)'),
              value: _gpsNavigation,
              onChanged: (value) {
                setState(() {
                  _gpsNavigation = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }
}

// Task 10: Review Booking Screen
class ReviewBookingScreen extends StatefulWidget {
  const ReviewBookingScreen({super.key});

  @override
  State<ReviewBookingScreen> createState() => _ReviewBookingScreenState();
}

class _ReviewBookingScreenState extends State<ReviewBookingScreen> {
  final List<String> _bookingDetails = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Review Booking')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Task 10: Local List Display',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Review your booking details below'),
            const SizedBox(height: 20),
            
            Expanded(
              child: ListView.builder(
                itemCount: _bookingDetails.length,
                itemBuilder: (context, index) {
                  return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.blue,
                        child: Text(
                          '${index + 1}',
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                      title: Text(_bookingDetails[index]),
                      subtitle: Text('Detail #${index + 1}'),
                    ),
                  );
                },
              ),
            ),
            
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _bookingDetails.add('Booking detail ${_bookingDetails.length + 1}');
                });
              },
              child: const Text('Add Booking Detail'),
            ),
          ],
        ),
      ),
    );
  }
}

// Task 10: Add Booking Screen
class AddBookingScreen extends StatefulWidget {
  const AddBookingScreen({super.key});

  @override
  State<AddBookingScreen> createState() => _AddBookingScreenState();
}

class _AddBookingScreenState extends State<AddBookingScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add New Booking')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Booking Details',
                border: OutlineInputBorder(),
                hintText: 'Enter booking details (e.g., "Toyota Camry - 3 days")',
                prefixIcon: Icon(Icons.add),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (_controller.text.isNotEmpty) {
                    Navigator.of(context).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Booking added successfully!'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  }
                },
                child: const Text('Add Booking'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
