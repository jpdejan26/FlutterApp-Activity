import 'package:flutter/material.dart';

class SimpleCarRentalScreen extends StatelessWidget {
  const SimpleCarRentalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Car Rental Booking - Tasks'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Forms & Input Handling Tasks',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            
            // Task 1: Simple username form
            _TaskCard(
              taskNumber: 1,
              title: 'Simple Username Form',
              description: 'TextFormField for entering username',
              child: const _SimpleUsernameForm(),
            ),
            
            const SizedBox(height: 16),
            
            // Task 2: Login form
            _TaskCard(
              taskNumber: 2,
              title: 'Login Form',
              description: 'Email and password fields with submit button',
              child: const _LoginForm(),
            ),
            
            const SizedBox(height: 16),
            
            // Task 3: Form validation
            _TaskCard(
              taskNumber: 3,
              title: 'Form Validation',
              description: 'Email contains @ and password not empty',
              child: const _ValidationForm(),
            ),
            
            const SizedBox(height: 16),
            
            // Task 4: GlobalKey form management
            _TaskCard(
              taskNumber: 4,
              title: 'GlobalKey Form Management',
              description: 'Using GlobalKey<FormState> for validation and submission',
              child: const _GlobalKeyForm(),
            ),
            
            const SizedBox(height: 16),
            
            // Task 5: Various input types
            _TaskCard(
              taskNumber: 5,
              title: 'Various Input Types',
              description: 'TextField, Checkbox, and Switch',
              child: const _VariousInputsForm(),
            ),
            
            const SizedBox(height: 16),
            
            // Task 6: Registration form
            _TaskCard(
              taskNumber: 6,
              title: 'Registration Form',
              description: 'Name, email, password, confirm password',
              child: const _RegistrationForm(),
            ),
            
            const SizedBox(height: 16),
            
            // Task 7: Dropdown menu
            _TaskCard(
              taskNumber: 7,
              title: 'Dropdown Menu',
              description: 'User role selection (Admin, User)',
              child: const _DropdownForm(),
            ),
            
            const SizedBox(height: 16),
            
            // Task 8: Date and time pickers
            _TaskCard(
              taskNumber: 8,
              title: 'Date & Time Pickers',
              description: 'Date picker and time picker inputs',
              child: const _DateTimePickerForm(),
            ),
            
            const SizedBox(height: 16),
            
            // Task 9: Controller text capture
            _TaskCard(
              taskNumber: 9,
              title: 'Controller Text Capture',
              description: 'Capture and display text from TextField controller',
              child: const _ControllerCaptureForm(),
            ),
            
            const SizedBox(height: 16),
            
            // Task 10: Local list display
            _TaskCard(
              taskNumber: 10,
              title: 'Local List Display',
              description: 'Save submitted data to local list and display below form',
              child: const _LocalListForm(),
            ),
          ],
        ),
      ),
    );
  }
}

class _TaskCard extends StatelessWidget {
  final int taskNumber;
  final String title;
  final String description;
  final Widget child;

  const _TaskCard({
    required this.taskNumber,
    required this.title,
    required this.description,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 30,
                  height: 30,
                  decoration: const BoxDecoration(
                    color: Colors.blue,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      '$taskNumber',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        description,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            child,
          ],
        ),
      ),
    );
  }
}

// Task 1: Simple username form
class _SimpleUsernameForm extends StatefulWidget {
  const _SimpleUsernameForm();

  @override
  State<_SimpleUsernameForm> createState() => _SimpleUsernameFormState();
}

class _SimpleUsernameFormState extends State<_SimpleUsernameForm> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: _controller,
          decoration: const InputDecoration(
            labelText: 'Username',
            border: OutlineInputBorder(),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

// Task 2: Login form
class _LoginForm extends StatefulWidget {
  const _LoginForm();

  @override
  State<_LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<_LoginForm> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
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
        ElevatedButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Login button pressed')),
            );
          },
          child: const Text('Submit'),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}

// Task 3: Form validation
class _ValidationForm extends StatefulWidget {
  const _ValidationForm();

  @override
  State<_ValidationForm> createState() => _ValidationFormState();
}

class _ValidationFormState extends State<_ValidationForm> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: _emailController,
          decoration: InputDecoration(
            labelText: 'Email',
            border: const OutlineInputBorder(),
            errorText: _emailController.text.isNotEmpty && !_emailController.text.contains('@')
                ? 'Email must contain @'
                : null,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _passwordController,
          decoration: InputDecoration(
            labelText: 'Password',
            border: const OutlineInputBorder(),
            errorText: _passwordController.text.isEmpty && _passwordController.text.isNotEmpty
                ? 'Password cannot be empty'
                : null,
          ),
          obscureText: true,
        ),
      ],
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}

// Task 4: GlobalKey form management
class _GlobalKeyForm extends StatefulWidget {
  const _GlobalKeyForm();

  @override
  State<_GlobalKeyForm> createState() => _GlobalKeyFormState();
}

class _GlobalKeyFormState extends State<_GlobalKeyForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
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
          const SizedBox(height: 8),
          TextFormField(
            controller: _passwordController,
            decoration: const InputDecoration(
              labelText: 'Password',
              border: OutlineInputBorder(),
            ),
            obscureText: true,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Password is required';
              }
              return null;
            },
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Form is valid!')),
                );
              }
            },
            child: const Text('Validate Form'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}

// Task 5: Various input types
class _VariousInputsForm extends StatefulWidget {
  const _VariousInputsForm();

  @override
  State<_VariousInputsForm> createState() => _VariousInputsFormState();
}

class _VariousInputsFormState extends State<_VariousInputsForm> {
  final TextEditingController _textController = TextEditingController();
  bool _checkboxValue = false;
  bool _switchValue = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: _textController,
          decoration: const InputDecoration(
            labelText: 'Text Field',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 8),
        CheckboxListTile(
          title: const Text('Checkbox'),
          value: _checkboxValue,
          onChanged: (value) {
            setState(() {
              _checkboxValue = value ?? false;
            });
          },
        ),
        SwitchListTile(
          title: const Text('Switch'),
          value: _switchValue,
          onChanged: (value) {
            setState(() {
              _switchValue = value;
            });
          },
        ),
      ],
    );
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }
}

// Task 6: Registration form
class _RegistrationForm extends StatefulWidget {
  const _RegistrationForm();

  @override
  State<_RegistrationForm> createState() => _RegistrationFormState();
}

class _RegistrationFormState extends State<_RegistrationForm> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: _nameController,
          decoration: const InputDecoration(
            labelText: 'Name',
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
      ],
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
class _DropdownForm extends StatefulWidget {
  const _DropdownForm();

  @override
  State<_DropdownForm> createState() => _DropdownFormState();
}

class _DropdownFormState extends State<_DropdownForm> {
  String _selectedRole = 'User';
  final List<String> _roles = ['Admin', 'User'];

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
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
    );
  }
}

// Task 8: Date and time pickers
class _DateTimePickerForm extends StatefulWidget {
  const _DateTimePickerForm();

  @override
  State<_DateTimePickerForm> createState() => _DateTimePickerFormState();
}

class _DateTimePickerFormState extends State<_DateTimePickerForm> {
  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = const TimeOfDay(hour: 12, minute: 0);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          title: Text('Date: ${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}'),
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
          title: Text('Time: ${_selectedTime.format(context)}'),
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
    );
  }
}

// Task 9: Controller text capture
class _ControllerCaptureForm extends StatefulWidget {
  const _ControllerCaptureForm();

  @override
  State<_ControllerCaptureForm> createState() => _ControllerCaptureFormState();
}

class _ControllerCaptureFormState extends State<_ControllerCaptureForm> {
  final TextEditingController _controller = TextEditingController();
  String _capturedText = '';

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: _controller,
          decoration: const InputDecoration(
            labelText: 'Enter text',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () {
            setState(() {
              _capturedText = _controller.text;
            });
          },
          child: const Text('Capture Text'),
        ),
        if (_capturedText.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text('Captured: $_capturedText'),
        ],
      ],
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

// Task 10: Local list display
class _LocalListForm extends StatefulWidget {
  const _LocalListForm();

  @override
  State<_LocalListForm> createState() => _LocalListFormState();
}

class _LocalListFormState extends State<_LocalListForm> {
  final TextEditingController _controller = TextEditingController();
  final List<String> _items = [];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: _controller,
          decoration: const InputDecoration(
            labelText: 'Add item to list',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () {
            if (_controller.text.isNotEmpty) {
              setState(() {
                _items.add(_controller.text);
                _controller.clear();
              });
            }
          },
          child: const Text('Add to List'),
        ),
        if (_items.isNotEmpty) ...[
          const SizedBox(height: 16),
          const Text('Submitted Items:', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ...(_items.asMap().entries.map((entry) {
            return ListTile(
              leading: Text('${entry.key + 1}.'),
              title: Text(entry.value),
            );
          }).toList()),
        ],
      ],
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
