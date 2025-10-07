import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'booking_screens.dart';
import 'profile_screens.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const _HomeScreen(),
    const _BookCarScreen(),
    const _MyBookingsScreen(),
    const _ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CarRent Pro'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (context) => const LoginScreen()),
              );
            },
          ),
        ],
      ),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        selectedItemColor: Colors.blue,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.car_rental),
            label: 'Book Car',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'My Bookings'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class _HomeScreen extends StatelessWidget {
  const _HomeScreen();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Welcome Card
          Card(
            color: Colors.blue.shade50,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Welcome to CarRent Pro!',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Find the perfect car for your journey. Browse our fleet and book your rental today.',
                    style: TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () {
                      DefaultTabController.of(context)?.animateTo(1);
                    },
                    icon: const Icon(Icons.car_rental),
                    label: const Text('Start Booking'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Quick Stats
          Row(
            children: [
              Expanded(
                child: _StatCard(
                  icon: Icons.car_rental,
                  title: 'Available Cars',
                  value: '25+',
                  color: Colors.green,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _StatCard(
                  icon: Icons.location_on,
                  title: 'Locations',
                  value: '10+',
                  color: Colors.orange,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Featured Cars
          const Text(
            'Featured Cars',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          SizedBox(
            height: 200,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _CarCard(
                  name: 'Toyota Camry',
                  price: '\₱545/day',
                  image: Icons.directions_car,
                  type: 'Sedan',
                ),
                _CarCard(
                  name: 'Honda CR-V',
                  price: '\₱455/day',
                  image: Icons.directions_car,
                  type: 'SUV',
                ),
                _CarCard(
                  name: 'BMW X5',
                  price: '\₱1095/day',
                  image: Icons.directions_car,
                  type: 'Luxury SUV',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, size: 32, color: color),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(
              title,
              style: const TextStyle(fontSize: 12),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _CarCard extends StatelessWidget {
  final String name;
  final String price;
  final IconData image;
  final String type;

  const _CarCard({
    required this.name,
    required this.price,
    required this.image,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(right: 12),
      child: Container(
        width: 160,
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(image, size: 48, color: Colors.blue),
            const SizedBox(height: 8),
            Text(
              name,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Text(
              type,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
            ),
            const Spacer(),
            Text(
              price,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.green,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BookCarScreen extends StatelessWidget {
  const _BookCarScreen();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Book Your Car',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Complete your car rental booking in a few simple steps',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 20),

          // Step 1: Customer Information (Task 1)
          Card(
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.blue,
                child: Text('1', style: TextStyle(color: Colors.white)),
              ),
              title: const Text('Customer Information'),
              subtitle: const Text('Enter your basic details'),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const CustomerInfoScreen()),
                );
              },
            ),
          ),
          const SizedBox(height: 12),

          // Step 2: Rental Period (Task 8)
          Card(
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.green,
                child: Text('2', style: TextStyle(color: Colors.white)),
              ),
              title: const Text('Rental Period'),
              subtitle: const Text('Select pickup and return dates'),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const RentalPeriodScreen()),
                );
              },
            ),
          ),
          const SizedBox(height: 12),

          // Step 3: Car Selection (Task 7)
          Card(
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.orange,
                child: Text('3', style: TextStyle(color: Colors.white)),
              ),
              title: const Text('Car Selection'),
              subtitle: const Text('Choose your preferred car type'),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const CarSelectionScreen()),
                );
              },
            ),
          ),
          const SizedBox(height: 12),

          // Step 4: Additional Services (Task 5)
          Card(
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.purple,
                child: Text('4', style: TextStyle(color: Colors.white)),
              ),
              title: const Text('Additional Services'),
              subtitle: const Text('Add insurance, GPS, and other services'),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const AdditionalServicesScreen()),
                );
              },
            ),
          ),
          const SizedBox(height: 12),

          // Step 5: Review & Confirm (Task 10)
          Card(
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.red,
                child: Text('5', style: TextStyle(color: Colors.white)),
              ),
              title: const Text('Review & Confirm'),
              subtitle: const Text('Review your booking details'),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const ReviewBookingScreen()),
                );
              },
            ),
          ),
        ],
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
              'Task 1: Customer Information',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Simple form with TextFormField for entering customer name',
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Customer Name',
                border: OutlineInputBorder(),
                hintText: 'Enter your full name',
                prefixIcon: Icon(Icons.person),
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

// Task 2: Login form with email and password fields
class _Task2LoginForm extends StatefulWidget {
  const _Task2LoginForm();

  @override
  State<_Task2LoginForm> createState() => _Task2LoginFormState();
}

class _Task2LoginFormState extends State<_Task2LoginForm> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Task 2: Customer Login Form',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Login form with email and password fields and submit button',
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: 'Email Address',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email),
                hintText: 'Enter your email',
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _passwordController,
              decoration: const InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.lock),
                hintText: 'Enter your password',
              ),
              obscureText: true,
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Login form submitted!'),
                      backgroundColor: Colors.blue,
                    ),
                  );
                },
                child: const Text('Login'),
              ),
            ),
          ],
        ),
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

// Task 3: Form validation (email contains @ and password not empty)
class _Task3ValidationForm extends StatefulWidget {
  const _Task3ValidationForm();

  @override
  State<_Task3ValidationForm> createState() => _Task3ValidationFormState();
}

class _Task3ValidationFormState extends State<_Task3ValidationForm> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  String? _emailError;
  String? _passwordError;

  void _validateFields() {
    setState(() {
      // Task 3: Email validation - must contain @
      if (_emailController.text.isEmpty) {
        _emailError = 'Email is required';
      } else if (!_emailController.text.contains('@')) {
        _emailError = 'Email must contain @ symbol';
      } else {
        _emailError = null;
      }

      // Task 3: Password validation - must not be empty
      if (_passwordController.text.isEmpty) {
        _passwordError = 'Password cannot be empty';
      } else {
        _passwordError = null;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Task 3: Form Validation',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Form validation: Email must contain @ and password cannot be empty',
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _emailController,
              decoration: InputDecoration(
                labelText: 'Email Address',
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.email),
                errorText: _emailError,
                hintText: 'Enter your email',
              ),
              onChanged: (value) => _validateFields(),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _passwordController,
              decoration: InputDecoration(
                labelText: 'Password',
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.lock),
                errorText: _passwordError,
                hintText: 'Enter your password',
              ),
              obscureText: true,
              onChanged: (value) => _validateFields(),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  _validateFields();
                  if (_emailError == null && _passwordError == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Form validation passed!'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Please fix validation errors'),
                        backgroundColor: Colors.red,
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
class _Task4GlobalKeyForm extends StatefulWidget {
  const _Task4GlobalKeyForm();

  @override
  State<_Task4GlobalKeyForm> createState() => _Task4GlobalKeyFormState();
}

class _Task4GlobalKeyFormState extends State<_Task4GlobalKeyForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Task 4: Contact Information (GlobalKey)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Use GlobalKey<FormState> to manage form validation and submission',
            ),
            const SizedBox(height: 12),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _emailController,
                    decoration: const InputDecoration(
                      labelText: 'Email Address',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.email),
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
                    controller: _phoneController,
                    decoration: const InputDecoration(
                      labelText: 'Phone Number',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.phone),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Phone number is required';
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
                              content: Text(
                                'Contact information validated successfully!',
                              ),
                              backgroundColor: Colors.green,
                            ),
                          );
                        }
                      },
                      child: const Text('Validate Contact Info'),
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
    _emailController.dispose();
    _phoneController.dispose();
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
  bool _insurance = false;
  bool _gpsNavigation = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Task 5: Additional Services',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Various input types: TextField, Checkbox, and Switch'),
            const SizedBox(height: 12),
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

// Task 6: Registration form
class _Task6RegistrationForm extends StatefulWidget {
  const _Task6RegistrationForm();

  @override
  State<_Task6RegistrationForm> createState() => _Task6RegistrationFormState();
}

class _Task6RegistrationFormState extends State<_Task6RegistrationForm> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _licenseController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Task 6: Driver Registration',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Registration form with name, email, license, and address fields',
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Full Name',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: 'Email Address',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _licenseController,
              decoration: const InputDecoration(
                labelText: 'Driver License Number',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.card_membership),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _addressController,
              decoration: const InputDecoration(
                labelText: 'Home Address',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.home),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (_nameController.text.isNotEmpty &&
                      _emailController.text.isNotEmpty &&
                      _licenseController.text.isNotEmpty &&
                      _addressController.text.isNotEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Driver registration completed!'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Please fill in all fields'),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },
                child: const Text('Register Driver'),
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
    _licenseController.dispose();
    _addressController.dispose();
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
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Task 7: Car Type Selection',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Dropdown menu to select car type (Admin, User roles)'),
            const SizedBox(height: 12),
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
            const SizedBox(height: 8),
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

// Task 8: Date and time pickers
class _Task8DateTimePickers extends StatefulWidget {
  const _Task8DateTimePickers();

  @override
  State<_Task8DateTimePickers> createState() => _Task8DateTimePickersState();
}

class _Task8DateTimePickersState extends State<_Task8DateTimePickers> {
  DateTime _pickupDate = DateTime.now();
  DateTime _returnDate = DateTime.now().add(const Duration(days: 1));
  TimeOfDay _pickupTime = const TimeOfDay(hour: 10, minute: 0);
  TimeOfDay _returnTime = const TimeOfDay(hour: 10, minute: 0);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Task 8: Rental Period',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Date picker and time picker for rental period'),
            const SizedBox(height: 12),

            // Pickup Date & Time
            Row(
              children: [
                Expanded(
                  child: ListTile(
                    title: Text(
                      'Pickup: ${_pickupDate.day}/${_pickupDate.month}/${_pickupDate.year}',
                    ),
                    trailing: const Icon(Icons.calendar_today),
                    onTap: () async {
                      final DateTime? picked = await showDatePicker(
                        context: context,
                        initialDate: _pickupDate,
                        firstDate: DateTime.now(),
                        lastDate: DateTime.now().add(const Duration(days: 365)),
                      );
                      if (picked != null) {
                        setState(() {
                          _pickupDate = picked;
                        });
                      }
                    },
                  ),
                ),
                Expanded(
                  child: ListTile(
                    title: Text('Time: ${_pickupTime.format(context)}'),
                    trailing: const Icon(Icons.access_time),
                    onTap: () async {
                      final TimeOfDay? picked = await showTimePicker(
                        context: context,
                        initialTime: _pickupTime,
                      );
                      if (picked != null) {
                        setState(() {
                          _pickupTime = picked;
                        });
                      }
                    },
                  ),
                ),
              ],
            ),

            // Return Date & Time
            Row(
              children: [
                Expanded(
                  child: ListTile(
                    title: Text(
                      'Return: ${_returnDate.day}/${_returnDate.month}/${_returnDate.year}',
                    ),
                    trailing: const Icon(Icons.calendar_today),
                    onTap: () async {
                      final DateTime? picked = await showDatePicker(
                        context: context,
                        initialDate: _returnDate,
                        firstDate: _pickupDate,
                        lastDate: DateTime.now().add(const Duration(days: 365)),
                      );
                      if (picked != null) {
                        setState(() {
                          _returnDate = picked;
                        });
                      }
                    },
                  ),
                ),
                Expanded(
                  child: ListTile(
                    title: Text('Time: ${_returnTime.format(context)}'),
                    trailing: const Icon(Icons.access_time),
                    onTap: () async {
                      final TimeOfDay? picked = await showTimePicker(
                        context: context,
                        initialTime: _returnTime,
                      );
                      if (picked != null) {
                        setState(() {
                          _returnTime = picked;
                        });
                      }
                    },
                  ),
                ),
              ],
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
  State<_Task9ControllerCapture> createState() =>
      _Task9ControllerCaptureState();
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
              'Task 9: Booking Notes',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Use controller to capture and display text from TextField',
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Booking Notes',
                border: OutlineInputBorder(),
                hintText: 'Add any special notes or requests',
                prefixIcon: Icon(Icons.note),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _capturedText = _controller.text;
                });
              },
              child: const Text('Capture Notes'),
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
              'Task 10: Booking History',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Save booking data to local list and display below form',
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'New Booking',
                border: OutlineInputBorder(),
                hintText:
                    'Enter booking details (e.g., "Toyota Camry - 3 days")',
                prefixIcon: Icon(Icons.add),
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
                        content: Text('Booking added to history!'),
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
                'Booking History:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              ...(_bookingList.asMap().entries.map((entry) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue,
                      child: Text(
                        '${entry.key + 1}',
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    title: Text(entry.value),
                    subtitle: Text('Booking #${entry.key + 1}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        setState(() {
                          _bookingList.removeAt(entry.key);
                        });
                      },
                    ),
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

class _MyBookingsScreen extends StatefulWidget {
  const _MyBookingsScreen();

  @override
  State<_MyBookingsScreen> createState() => _MyBookingsScreenState();
}

class _MyBookingsScreenState extends State<_MyBookingsScreen> {
  // Task 10: Local list display - Booking history
  final List<String> _bookingHistory = [
    'Toyota Camry - 3 days (Oct 4-7, 2025)',
    'Honda CR-V - 5 days (Oct 2-Oct 7, 2025)',
    'BMW X5 - 2 days (Oct 5-7, 2025)',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'My Bookings',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Your booking history and current reservations',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),
            
            // Task 10: Local list display
            Expanded(
              child: _bookingHistory.isEmpty
                  ? const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.list_alt, size: 80, color: Colors.grey),
                          SizedBox(height: 16),
                          Text(
                            'No Bookings Yet',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Your booking history will appear here.\nBook a car to get started!',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: _bookingHistory.length,
                      itemBuilder: (context, index) {
                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: Colors.blue,
                              child: Text(
                                '${index + 1}',
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                            title: Text(_bookingHistory[index]),
                            subtitle: Text('Booking #${index + 1}'),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                setState(() {
                                  _bookingHistory.removeAt(index);
                                });
                              },
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => const AddBookingScreen()),
          );
        },
        child: const Icon(Icons.add),
        tooltip: 'Add New Booking',
      ),
    );
  }
}

class _ProfileScreen extends StatelessWidget {
  const _ProfileScreen();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Account Settings',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),

          // Task 2: Login form
          Card(
            child: ListTile(
              leading: const Icon(Icons.login, color: Colors.blue),
              title: const Text('Login Settings'),
              subtitle: const Text('Update your login credentials'),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const LoginSettingsScreen()),
                );
              },
            ),
          ),
          const SizedBox(height: 12),

          // Task 3: Form validation
          Card(
            child: ListTile(
              leading: const Icon(Icons.verified_user, color: Colors.green),
              title: const Text('Security Settings'),
              subtitle: const Text('Validate and secure your account'),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const SecuritySettingsScreen()),
                );
              },
            ),
          ),
          const SizedBox(height: 12),

          // Task 4: GlobalKey form management
          Card(
            child: ListTile(
              leading: const Icon(Icons.settings, color: Colors.orange),
              title: const Text('Account Management'),
              subtitle: const Text('Manage your account details'),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const AccountManagementScreen()),
                );
              },
            ),
          ),
          const SizedBox(height: 12),

          // Task 6: Registration form
          Card(
            child: ListTile(
              leading: const Icon(Icons.person_add, color: Colors.purple),
              title: const Text('Update Profile'),
              subtitle: const Text('Update your personal information'),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const UpdateProfileScreen()),
                );
              },
            ),
          ),
          const SizedBox(height: 12),

          // Task 9: Controller text capture
          Card(
            child: ListTile(
              leading: const Icon(Icons.note_add, color: Colors.red),
              title: const Text('Notes & Preferences'),
              subtitle: const Text('Add notes and preferences'),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const NotesPreferencesScreen()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
