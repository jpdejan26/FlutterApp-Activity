import 'package:flutter/material.dart';

class CarRentalBookingScreen extends StatelessWidget {
  const CarRentalBookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Car Rental Booking Service'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Car Rental Booking Forms',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            
            // Task 1: Simple username form
            _Task1Form(),
            SizedBox(height: 20),
            
            // Task 2 & 3: Login form with validation
            _Task2LoginForm(),
            SizedBox(height: 20),
            
            // Task 4: GlobalKey form management
            _Task4GlobalKeyForm(),
            SizedBox(height: 20),
            
            // Task 5: Various input types
            _Task5VariousInputs(),
            SizedBox(height: 20),
            
            // Task 6: Registration form
            _Task6RegistrationForm(),
            SizedBox(height: 20),
            
            // Task 7: Dropdown menu
            _Task7DropdownForm(),
            SizedBox(height: 20),
            
            // Task 8: Date and time pickers
            _Task8DateTimePickers(),
            SizedBox(height: 20),
            
            // Task 9: Controller text capture
            _Task9ControllerCapture(),
            SizedBox(height: 20),
            
            // Task 10: Local list display
            _Task10LocalList(),
          ],
        ),
      ),
    );
  }
}

// Task 1: Simple form with TextFormField for username
class _Task1Form extends StatefulWidget {
  const _Task1Form();

  @override
  State<_Task1Form> createState() => _Task1FormState();
}

class _Task1FormState extends State<_Task1Form> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Task 1: Simple Username Form',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Create a simple form with a TextFormField for entering a username'),
            const SizedBox(height: 12),
            TextFormField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Username',
                border: OutlineInputBorder(),
                hintText: 'Enter your username',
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

// Task 2 & 3: Login form with validation
class _Task2LoginForm extends StatefulWidget {
  const _Task2LoginForm();

  @override
  State<_Task2LoginForm> createState() => _Task2LoginFormState();
}

class _Task2LoginFormState extends State<_Task2LoginForm> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  
  // Static login credentials
  final String _staticUsername = 'user';
  final String _staticPassword = 'pass123';

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Task 2 & 3: Login Form with Validation',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Build a login form with email and password fields. Add validation to check if email contains "@" and password is not empty.'),
            const SizedBox(height: 8),
            const Text(
              'Static Login: Username: user, Password: pass123',
              style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic, color: Colors.blue),
            ),
            const SizedBox(height: 12),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _emailController,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder(),
                      hintText: 'Enter your email',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Email is required';
                      }
                      if (!value.contains('@')) {
                        return 'Email must contain @ symbol';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _passwordController,
                    decoration: const InputDecoration(
                      labelText: 'Password',
                      border: OutlineInputBorder(),
                      hintText: 'Enter your password',
                    ),
                    obscureText: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Password cannot be empty';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _handleLogin,
                      child: const Text('Login'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleLogin() {
    if (_formKey.currentState!.validate()) {
      // Check static credentials
      if (_emailController.text == _staticUsername && _passwordController.text == _staticPassword) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Login successful! Welcome to Car Rental Service'),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Login failed! Invalid credentials'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}

// Task 4: GlobalKey form management
class _Task4GlobalKeyForm extends StatefulWidget {
  const _Task4GlobalKeyForm();

  @override
  State<_Task4GlobalKeyForm> createState() => _Task4GlobalKeyFormState();
}

class _Task4GlobalKeyFormState extends State<_Task4GlobalKeyForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Task 4: GlobalKey Form Management',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Use a GlobalKey<FormState> to manage form validation and submission.'),
            const SizedBox(height: 12),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: 'Full Name',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Name is required';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _emailController,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Email is required';
                      }
                      if (!value.contains('@')) {
                        return 'Email must contain @';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Form validation successful!'),
                              backgroundColor: Colors.green,
                            ),
                          );
                        }
                      },
                      child: const Text('Validate Form'),
                    ),
                  ),
                ],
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
    _emailController.dispose();
    super.dispose();
  }
}

// Task 5: Various input types
class _Task5VariousInputs extends StatefulWidget {
  const _Task5VariousInputs();

  @override
  State<_Task5VariousInputs> createState() => _Task5VariousInputsState();
}

class _Task5VariousInputsState extends State<_Task5VariousInputs> {
  final TextEditingController _textController = TextEditingController();
  bool _checkboxValue = false;
  bool _switchValue = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Task 5: Various Input Types',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Create a form with different input types: TextField, Checkbox, and Switch.'),
            const SizedBox(height: 12),
            TextField(
              controller: _textController,
              decoration: const InputDecoration(
                labelText: 'Text Field',
                border: OutlineInputBorder(),
                hintText: 'Enter some text',
              ),
            ),
            const SizedBox(height: 12),
            CheckboxListTile(
              title: const Text('Insurance Coverage'),
              subtitle: const Text('Add insurance to your rental'),
              value: _checkboxValue,
              onChanged: (value) {
                setState(() {
                  _checkboxValue = value ?? false;
                });
              },
            ),
            SwitchListTile(
              title: const Text('GPS Navigation'),
              subtitle: const Text('Include GPS navigation'),
              value: _switchValue,
              onChanged: (value) {
                setState(() {
                  _switchValue = value;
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

// Task 6: Registration form
class _Task6RegistrationForm extends StatefulWidget {
  const _Task6RegistrationForm();

  @override
  State<_Task6RegistrationForm> createState() => _Task6RegistrationFormState();
}

class _Task6RegistrationFormState extends State<_Task6RegistrationForm> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Task 6: Registration Form',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Build a registration form with name, email, password, and confirm password fields.'),
            const SizedBox(height: 12),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Full Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _passwordController,
              decoration: const InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
              obscureText: true,
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _confirmPasswordController,
              decoration: const InputDecoration(
                labelText: 'Confirm Password',
                border: OutlineInputBorder(),
              ),
              obscureText: true,
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (_passwordController.text == _confirmPasswordController.text) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Registration successful!'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Passwords do not match!'),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },
                child: const Text('Register'),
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
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }
}

// Task 7: Dropdown menu
class _Task7DropdownForm extends StatefulWidget {
  const _Task7DropdownForm();

  @override
  State<_Task7DropdownForm> createState() => _Task7DropdownFormState();
}

class _Task7DropdownFormState extends State<_Task7DropdownForm> {
  String _selectedRole = 'User';
  final List<String> _roles = ['Admin', 'User', 'Manager'];

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Task 7: Dropdown Menu',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Implement a dropdown menu inside a form to select a user role (Admin, User).'),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _selectedRole,
              decoration: const InputDecoration(
                labelText: 'User Role',
                border: OutlineInputBorder(),
              ),
              items: _roles.map((String role) {
                return DropdownMenuItem<String>(
                  value: role,
                  child: Text(role),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  _selectedRole = newValue!;
                });
              },
            ),
            const SizedBox(height: 8),
            Text('Selected Role: $_selectedRole'),
          ],
        ),
      ),
    );
  }
}

// Task 8: Date and time pickers
class _Task8DateTimePickers extends StatefulWidget {
  const _Task8DateTimePickers();

  @override
  State<_Task8DateTimePickers> createState() => _Task8DateTimePickersState();
}

class _Task8DateTimePickersState extends State<_Task8DateTimePickers> {
  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = const TimeOfDay(hour: 10, minute: 0);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Task 8: Date & Time Pickers',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Add a date picker and time picker input to a form.'),
            const SizedBox(height: 12),
            ListTile(
              title: Text('Pickup Date: ${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}'),
              trailing: const Icon(Icons.calendar_today),
              onTap: () async {
                final DateTime? picked = await showDatePicker(
                  context: context,
                  initialDate: _selectedDate,
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 365)),
                );
                if (picked != null) {
                  setState(() {
                    _selectedDate = picked;
                  });
                }
              },
            ),
            ListTile(
              title: Text('Pickup Time: ${_selectedTime.format(context)}'),
              trailing: const Icon(Icons.access_time),
              onTap: () async {
                final TimeOfDay? picked = await showTimePicker(
                  context: context,
                  initialTime: _selectedTime,
                );
                if (picked != null) {
                  setState(() {
                    _selectedTime = picked;
                  });
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

// Task 9: Controller text capture
class _Task9ControllerCapture extends StatefulWidget {
  const _Task9ControllerCapture();

  @override
  State<_Task9ControllerCapture> createState() => _Task9ControllerCaptureState();
}

class _Task9ControllerCaptureState extends State<_Task9ControllerCapture> {
  final TextEditingController _controller = TextEditingController();
  String _capturedText = '';

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Task 9: Controller Text Capture',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Use a controller to capture and display text from a TextField after pressing a button.'),
            const SizedBox(height: 12),
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Enter customer information',
                border: OutlineInputBorder(),
                hintText: 'Type something here',
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _capturedText = _controller.text;
                });
              },
              child: const Text('Capture Text'),
            ),
            if (_capturedText.isNotEmpty) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  border: Border.all(color: Colors.green.shade200),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text('Captured: $_capturedText'),
              ),
            ],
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

// Task 10: Local list display
class _Task10LocalList extends StatefulWidget {
  const _Task10LocalList();

  @override
  State<_Task10LocalList> createState() => _Task10LocalListState();
}

class _Task10LocalListState extends State<_Task10LocalList> {
  final TextEditingController _controller = TextEditingController();
  final List<String> _bookingList = [];

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Task 10: Local List Display',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Create a form that saves data into a local list and displays the submitted inputs below the form.'),
            const SizedBox(height: 12),
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Car Rental Booking',
                border: OutlineInputBorder(),
                hintText: 'Enter booking details (e.g., "Toyota Camry - 3 days")',
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (_controller.text.isNotEmpty) {
                    setState(() {
                      _bookingList.add(_controller.text);
                      _controller.clear();
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Booking added to list!'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  }
                },
                child: const Text('Add Booking'),
              ),
            ),
            if (_bookingList.isNotEmpty) ...[
              const SizedBox(height: 16),
              const Text(
                'Submitted Bookings:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              ...(_bookingList.asMap().entries.map((entry) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text('${entry.key + 1}'),
                    ),
                    title: Text(entry.value),
                    subtitle: Text('Booking #${entry.key + 1}'),
                  ),
                );
              }).toList()),
            ],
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
