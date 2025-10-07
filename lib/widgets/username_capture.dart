import 'package:flutter/material.dart';

// Task 1: Simple form with a TextField for entering a username
// Task 9: Use a controller to capture and display text after pressing a button

class UsernameCapture extends StatefulWidget {
  const UsernameCapture({super.key});

  @override
  State<UsernameCapture> createState() => _UsernameCaptureState();
}

class _UsernameCaptureState extends State<UsernameCapture> {
  final TextEditingController _customerIdController = TextEditingController();
  final TextEditingController _licenseNumberController = TextEditingController();
  String _capturedData = '';

  @override
  void dispose() {
    _customerIdController.dispose();
    _licenseNumberController.dispose();
    super.dispose();
  }

  void _captureCustomerInfo() {
    // Task 9: Capture text from controllers and display it
    setState(() {
      _capturedData = 'Customer ID: ${_customerIdController.text}\n'
          'License Number: ${_licenseNumberController.text}\n'
          'Captured at: ${DateTime.now().toString().substring(0, 19)}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Customer Profile Capture',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Quick customer information lookup',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 24),
          
          Card(
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Customer Information',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  
                  // Task 1: Simple form with TextField
                  TextField(
                    controller: _customerIdController,
                    decoration: const InputDecoration(
                      labelText: 'Customer ID',
                      prefixIcon: Icon(Icons.person),
                      border: OutlineInputBorder(),
                      hintText: 'Enter customer ID or name',
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  TextField(
                    controller: _licenseNumberController,
                    decoration: const InputDecoration(
                      labelText: 'Driver\'s License Number',
                      prefixIcon: Icon(Icons.card_membership),
                      border: OutlineInputBorder(),
                      hintText: 'Enter license number',
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      // Task 9: Capture text from controller and display it
                      onPressed: _captureCustomerInfo,
                      icon: const Icon(Icons.search),
                      label: const Text('Capture & Search'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Task 9: Display captured data
          if (_capturedData.isNotEmpty) ...[
            const SizedBox(height: 16),
            Card(
              color: Colors.green.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.check_circle, color: Colors.green.shade700),
                        const SizedBox(width: 8),
                        Text(
                          'Captured Information:',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.green.shade700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _capturedData,
                      style: const TextStyle(fontFamily: 'monospace'),
                    ),
                  ],
                ),
              ),
            ),
          ],
          
          const SizedBox(height: 16),
          
          // Additional customer lookup features
          Card(
            color: Colors.blue.shade50,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.blue.shade700),
                      const SizedBox(width: 8),
                      Text(
                        'Quick Actions:',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.blue.shade700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ActionChip(
                        label: const Text('View Bookings'),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Viewing customer bookings...')),
                          );
                        },
                      ),
                      ActionChip(
                        label: const Text('Payment History'),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Loading payment history...')),
                          );
                        },
                      ),
                      ActionChip(
                        label: const Text('Edit Profile'),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Opening profile editor...')),
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}


