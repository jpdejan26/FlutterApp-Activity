// ============================================================================
// FLUTTER ACTIVITY 4 - NAVIGATION & STATE MANAGEMENT
// CarRent Pro - Complete Implementation
// ============================================================================

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/cart_provider.dart';
import 'providers/theme_provider.dart';
import 'providers/todo_provider.dart';
import 'views/navigation_screens.dart';
import 'views/state_management_screens.dart';
import 'views/media_assets_screens.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ACTIVITY 4 - STATE MANAGEMENT: Task 2 - ChangeNotifier with Provider
    // MultiProvider setup for global state management
    return MultiProvider(
      providers: [
        // ACTIVITY 4 - STATE MANAGEMENT: Task 1 - Shopping cart app using Provider
        ChangeNotifierProvider(create: (_) => CartProvider()),
        // ACTIVITY 4 - STATE MANAGEMENT: Task 4 - Theme switcher using Provider
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        // ACTIVITY 4 - STATE MANAGEMENT: Task 5 - Todo list app using Provider
        ChangeNotifierProvider(create: (_) => TodoProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
    return MaterialApp(
            title: 'CarRent Pro - Activity 4',
            theme: themeProvider.lightTheme,
            darkTheme: themeProvider.darkTheme,
            themeMode: themeProvider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: const LoginScreen(),
            // ACTIVITY 4 - NAVIGATION: Task 7 - Named routes for three screens
            routes: {
              '/home': (context) => const HomeRouteScreen(),
              '/about': (context) => const AboutRouteScreen(),
              '/contact': (context) => const ContactRouteScreen(),
            },
      debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}

// Enhanced Login Screen with Activity 4 integration
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.blue[400]!, Colors.blue[600]!],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.car_rental,
                        size: 80,
                        color: Colors.blue,
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'CarRent Pro',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Activity 4 - Navigation & State Management',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 32),
                      
                      // Login Form
                      TextField(
                        controller: _emailController,
                        decoration: const InputDecoration(
                          labelText: 'Email',
                          prefixIcon: Icon(Icons.email),
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        controller: _passwordController,
                        decoration: const InputDecoration(
                          labelText: 'Password',
                          prefixIcon: Icon(Icons.lock),
                          border: OutlineInputBorder(),
                        ),
                        obscureText: true,
                      ),
                      const SizedBox(height: 24),
                      
                      // Login Button
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (context) => const MainDashboardScreen()),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text(
                            'Login',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 24),
                      
                      // Demo Access Button
                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => const MainDashboardScreen()),
                          );
                        },
                        child: const Text(
                          'Continue as Demo User',
                          style: TextStyle(color: Colors.blue),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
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

// ACTIVITY 4 - NAVIGATION: Task 10 - Complete navigation flow with Drawer and Bottom Tabs
// Main Dashboard Screen that combines all Activity 4 features
class MainDashboardScreen extends StatefulWidget {
  const MainDashboardScreen({super.key});

  @override
  State<MainDashboardScreen> createState() => _MainDashboardScreenState();
}

class _MainDashboardScreenState extends State<MainDashboardScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const HomeTab(),
    const NavigationTab(),
    const StateManagementTab(),
    const MediaAssetsTab(),
    const SettingsTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CarRent Pro - Activity 4'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          // ACTIVITY 4 - STATE MANAGEMENT: Task 4 - Theme switcher using Provider
          Consumer<ThemeProvider>(
            builder: (context, themeProvider, child) {
              return IconButton(
                icon: Icon(themeProvider.isDarkMode ? Icons.light_mode : Icons.dark_mode),
                onPressed: () {
                  themeProvider.toggleTheme();
                },
              );
            },
          ),
        ],
      ),
      // ACTIVITY 4 - NAVIGATION: Task 2 - Drawer menu with three different pages
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.car_rental,
                    size: 50,
                    color: Colors.white,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'CarRent Pro',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Activity 4 Demo',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home, color: Colors.blue),
              title: const Text('Home'),
              onTap: () {
                setState(() => _selectedIndex = 0);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.navigation, color: Colors.green),
              title: const Text('Navigation'),
              onTap: () {
                setState(() => _selectedIndex = 1);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings, color: Colors.orange),
              title: const Text('State Management'),
              onTap: () {
                setState(() => _selectedIndex = 2);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library, color: Colors.purple),
              title: const Text('Media & Assets'),
              onTap: () {
                setState(() => _selectedIndex = 3);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings, color: Colors.grey),
              title: const Text('Settings'),
              onTap: () {
                setState(() => _selectedIndex = 4);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      body: _screens[_selectedIndex],
      // ACTIVITY 4 - NAVIGATION: Task 3 - BottomNavigationBar with three tabs
      // ACTIVITY 4 - NAVIGATION: Task 5 - Icons in each BottomNavigationBar item
      // ACTIVITY 4 - NAVIGATION: Task 6 - Combined Drawer and BottomNavigationBar
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.navigation),
            label: 'Navigation',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'State',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.photo_library),
            label: 'Media',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

// Home Tab - Overview of all features
class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Activity 4 - Navigation & State Management',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Complete implementation of Flutter Activity 4 features integrated into CarRent Pro',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 24),
          
          // Navigation Features
          _buildFeatureCard(
            context,
            'Navigation Features',
            'Navigator.push(), Drawer, BottomNavigationBar, TabBar, Named Routes',
            Icons.navigation,
            Colors.blue,
            () {
              // Navigate to navigation tab
            },
          ),
          
          const SizedBox(height: 16),
          
          // State Management Features
          _buildFeatureCard(
            context,
            'State Management',
            'Provider, ChangeNotifier, context.read() vs context.watch(), Theme switching',
            Icons.settings,
            Colors.green,
            () {
              // Navigate to state management tab
            },
          ),
          
          const SizedBox(height: 16),
          
          // Media & Assets Features
          _buildFeatureCard(
            context,
            'Media & Assets',
            'Images, Videos, Audio, Icons, Fonts, Gallery, Carousel',
            Icons.photo_library,
            Colors.orange,
            () {
              // Navigate to media tab
            },
          ),
          
          const SizedBox(height: 24),
          
          // Quick Stats
          Row(
            children: [
              Expanded(
                child: _buildStatCard('Navigation Tasks', '10', Icons.navigation, Colors.blue),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard('State Tasks', '5', Icons.settings, Colors.green),
              ),
            ],
          ),
          
          const SizedBox(height: 12),
          
          Row(
            children: [
              Expanded(
                child: _buildStatCard('Media Tasks', '19', Icons.photo_library, Colors.orange),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard('Total Features', '34', Icons.check_circle, Colors.purple),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard(BuildContext context, String title, String description, IconData icon, Color color, VoidCallback onTap) {
    return Card(
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 30),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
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

// Navigation Tab - All navigation features
class NavigationTab extends StatelessWidget {
  const NavigationTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Navigation Features',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          
          _buildNavigationCard(
            context,
            'Two Screens Navigation',
            'Navigator.push() and Navigator.pop()',
            Icons.arrow_forward,
            Colors.blue,
            () => Navigator.push(context, MaterialPageRoute(builder: (context) => const FirstScreen())),
          ),
          
          _buildNavigationCard(
            context,
            'Drawer Menu',
            'Three different pages with drawer navigation',
            Icons.menu,
            Colors.green,
            () => Navigator.push(context, MaterialPageRoute(builder: (context) => const DrawerMenuScreen())),
          ),
          
          _buildNavigationCard(
            context,
            'Bottom Navigation',
            'Three tabs with BottomNavigationBar',
            Icons.navigation,
            Colors.orange,
            () => Navigator.push(context, MaterialPageRoute(builder: (context) => const BottomNavScreen())),
          ),
          
          _buildNavigationCard(
            context,
            'TabBar with TabBarView',
            'Two screens inside a Scaffold with tabs',
            Icons.tab,
            Colors.purple,
            () => Navigator.push(context, MaterialPageRoute(builder: (context) => const TabBarScreen())),
          ),
          
          _buildNavigationCard(
            context,
            'Named Routes',
            'Home, About, and Contact screens with named routes',
            Icons.route,
            Colors.teal,
            () => Navigator.push(context, MaterialPageRoute(builder: (context) => const NamedRoutesScreen())),
          ),
          
          _buildNavigationCard(
            context,
            'Push vs PushReplacement',
            'Demonstrate the difference between push methods',
            Icons.compare_arrows,
            Colors.red,
            () => Navigator.push(context, MaterialPageRoute(builder: (context) => const PushDemoScreen())),
          ),
          
          _buildNavigationCard(
            context,
            'AppBar TabBar',
            'TabBar inside AppBar with Chats, Status, Calls',
            Icons.chat,
            Colors.indigo,
            () => Navigator.push(context, MaterialPageRoute(builder: (context) => const AppBarTabScreen())),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationCard(BuildContext context, String title, String description, IconData icon, Color color, VoidCallback onTap) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(description),
        trailing: const Icon(Icons.arrow_forward),
        onTap: onTap,
      ),
    );
  }
}

// State Management Tab - All state management features
class StateManagementTab extends StatelessWidget {
  const StateManagementTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'State Management Features',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          
          _buildStateCard(
            context,
            'Shopping Cart App',
            'Add items using Provider state management',
            Icons.shopping_cart,
            Colors.blue,
            () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ShoppingCartScreen())),
          ),
          
          _buildStateCard(
            context,
            'ChangeNotifier Demo',
            'Update UI when data changes with ChangeNotifier',
            Icons.update,
            Colors.green,
            () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ChangeNotifierDemoScreen())),
          ),
          
          _buildStateCard(
            context,
            'Context.read() vs context.watch()',
            'Demonstrate the difference between context methods',
            Icons.compare,
            Colors.orange,
            () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ContextDemoScreen())),
          ),
          
          _buildStateCard(
            context,
            'Theme Switcher',
            'Dark/light mode using Provider',
            Icons.palette,
            Colors.purple,
            () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ThemeSwitcherScreen())),
          ),
          
          _buildStateCard(
            context,
            'Todo List App',
            'Simple to-do list using Provider for state management',
            Icons.checklist,
            Colors.teal,
            () => Navigator.push(context, MaterialPageRoute(builder: (context) => const TodoListScreen())),
          ),
        ],
      ),
    );
  }

  Widget _buildStateCard(BuildContext context, String title, String description, IconData icon, Color color, VoidCallback onTap) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(description),
        trailing: const Icon(Icons.arrow_forward),
        onTap: onTap,
      ),
    );
  }
}

// Media & Assets Tab - All media and assets features
class MediaAssetsTab extends StatelessWidget {
  const MediaAssetsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Media & Assets Features',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          
          _buildMediaCard(
            context,
            'Local Images',
            'Display images using Image.asset()',
            Icons.image,
            Colors.blue,
            () => Navigator.push(context, MaterialPageRoute(builder: (context) => const LocalImageScreen())),
          ),
          
          _buildMediaCard(
            context,
            'Network Images',
            'Display images from internet using Image.network()',
            Icons.cloud_download,
            Colors.green,
            () => Navigator.push(context, MaterialPageRoute(builder: (context) => const NetworkImageScreen())),
          ),
          
          _buildMediaCard(
            context,
            'Circular Images',
            'Add circular border to images using BoxDecoration',
            Icons.circle,
            Colors.orange,
            () => Navigator.push(context, MaterialPageRoute(builder: (context) => const CircularImageScreen())),
          ),
          
          _buildMediaCard(
            context,
            'Image GridView',
            'Display list of images from assets in a GridView',
            Icons.grid_view,
            Colors.purple,
            () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ImageGridViewScreen())),
          ),
          
          _buildMediaCard(
            context,
            'Video Player',
            'Video player using video_player package',
            Icons.videocam,
            Colors.red,
            () => Navigator.push(context, MaterialPageRoute(builder: (context) => const VideoPlayerScreen())),
          ),
          
          _buildMediaCard(
            context,
            'Enhanced Video Player',
            'Video player with controls using chewie package',
            Icons.video_settings,
            Colors.indigo,
            () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ChewieVideoPlayerScreen())),
          ),
          
          _buildMediaCard(
            context,
            'Audio Player',
            'Play audio using audioplayers package',
            Icons.audiotrack,
            Colors.teal,
            () => Navigator.push(context, MaterialPageRoute(builder: (context) => const AudioPlayerScreen())),
          ),
          
          _buildMediaCard(
            context,
            'Material Icons',
            'Display Material Icons with dynamic color and size',
            Icons.star,
            Colors.amber,
            () => Navigator.push(context, MaterialPageRoute(builder: (context) => const MaterialIconsScreen())),
          ),
          
          _buildMediaCard(
            context,
            'Custom Icons',
            'Custom icon set using flutter_icons package',
            Icons.extension,
            Colors.brown,
            () => Navigator.push(context, MaterialPageRoute(builder: (context) => const CustomIconsScreen())),
          ),
          
          _buildMediaCard(
            context,
            'Custom Fonts',
            'Roboto and Poppins fonts with different text styles',
            Icons.font_download,
            Colors.cyan,
            () => Navigator.push(context, MaterialPageRoute(builder: (context) => const CustomFontsScreen())),
          ),
          
          _buildMediaCard(
            context,
            'Profile Card',
            'Profile card with image, custom icon, and styled text',
            Icons.person,
            Colors.pink,
            () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfileCardScreen())),
          ),
          
          _buildMediaCard(
            context,
            'Gallery Carousel',
            'Gallery app that loads images from assets',
            Icons.photo_library,
            Colors.deepOrange,
            () => Navigator.push(context, MaterialPageRoute(builder: (context) => const GalleryScreen())),
          ),
          
          _buildMediaCard(
            context,
            'Media Player',
            'Video + Audio player with play, pause, and stop buttons',
            Icons.play_circle,
            Colors.deepPurple,
            () => Navigator.push(context, MaterialPageRoute(builder: (context) => const MediaPlayerScreen())),
          ),
        ],
      ),
    );
  }

  Widget _buildMediaCard(BuildContext context, String title, String description, IconData icon, Color color, VoidCallback onTap) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(description),
        trailing: const Icon(Icons.arrow_forward),
        onTap: onTap,
      ),
    );
  }
}

// Settings Tab - App settings and theme switching
class SettingsTab extends StatelessWidget {
  const SettingsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Settings',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          
          // Theme Settings
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Theme Settings',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Consumer<ThemeProvider>(
                    builder: (context, themeProvider, child) {
                      return SwitchListTile(
                        title: const Text('Dark Mode'),
                        subtitle: const Text('Toggle between light and dark theme'),
                        value: themeProvider.isDarkMode,
                        onChanged: (value) {
                          themeProvider.toggleTheme();
                        },
                        secondary: Icon(
                          themeProvider.isDarkMode ? Icons.dark_mode : Icons.light_mode,
                          color: themeProvider.isDarkMode ? Colors.orange : Colors.blue,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 16),
          
          // App Info
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'App Information',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  const ListTile(
                    leading: Icon(Icons.info, color: Colors.blue),
                    title: Text('App Name'),
                    subtitle: Text('CarRent Pro - Activity 4'),
                  ),
                  const ListTile(
                    leading: Icon(Icons.code, color: Colors.green),
                    title: Text('Version'),
                    subtitle: Text('1.0.0'),
                  ),
                  const ListTile(
                    leading: Icon(Icons.developer_mode, color: Colors.orange),
                    title: Text('Developer'),
                    subtitle: Text('Flutter Activity 4 Implementation'),
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Features Summary
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Features Implemented',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  _buildFeatureItem('Navigation Tasks', '10', Colors.blue),
                  _buildFeatureItem('State Management Tasks', '5', Colors.green),
                  _buildFeatureItem('Media & Assets Tasks', '19', Colors.orange),
                  _buildFeatureItem('Total Features', '34', Colors.purple),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureItem(String title, String count, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              count,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}