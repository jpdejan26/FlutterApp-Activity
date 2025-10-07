import 'package:flutter/material.dart';
import '../widgets/customer_registration_form.dart';
import '../widgets/customer_login_form.dart';
import '../widgets/car_booking_form.dart';
import '../widgets/username_capture.dart';
import '../widgets/booking_list.dart';
import '../widgets/document_tracking.dart';

class CarRentalHomeScreen extends StatefulWidget {
  const CarRentalHomeScreen({super.key});

  @override
  State<CarRentalHomeScreen> createState() => _CarRentalHomeScreenState();
}

class _CarRentalHomeScreenState extends State<CarRentalHomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const _DashboardScreen(),
    const CustomerRegistrationForm(),
    const CustomerLoginForm(),
    const CarBookingForm(),
    const UsernameCapture(),
    const BookingList(),
    const DocumentTracking(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CarRent Pro'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        elevation: 0,
      ),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_add),
            label: 'Register',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.login),
            label: 'Login',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.car_rental),
            label: 'Book Car',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list),
            label: 'Bookings',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.description),
            label: 'Documents',
          ),
        ],
      ),
    );
  }
}

class _DashboardScreen extends StatelessWidget {
  const _DashboardScreen();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.car_rental,
                        size: 48,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Welcome to CarRent Pro',
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Your trusted car rental booking & payment system',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Features',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          const _FeatureCard(
            icon: Icons.person_add,
            title: 'Customer Registration',
            description: 'Register new customers with role-based access',
          ),
          const _FeatureCard(
            icon: Icons.login,
            title: 'Secure Login',
            description: 'Email and password validation with form management',
          ),
          const _FeatureCard(
            icon: Icons.car_rental,
            title: 'Car Booking',
            description: 'Complete booking form with date/time selection',
          ),
          const _FeatureCard(
            icon: Icons.payment,
            title: 'Payment Processing',
            description: 'Secure payment handling and confirmation',
          ),
          const _FeatureCard(
            icon: Icons.description,
            title: 'Document Tracking',
            description: 'Track rental documents and agreements',
          ),
          const _FeatureCard(
            icon: Icons.list,
            title: 'Booking Management',
            description: 'View and manage all rental bookings',
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Icon(
              icon,
              size: 32,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
