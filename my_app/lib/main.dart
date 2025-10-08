import 'package:flutter/material.dart';
import 'screens/form_screen.dart';
import 'screens/product_form_screen.dart';

// Starts the Flutter application by inflating the widget tree with MyApp as the root.
void main() {
  runApp(const MyApp());
}

// Defines the application's root widget, setting up the material theme and navigation structure.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Registration App by Dion',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: Colors.indigo,
        ).copyWith(
          secondary: Colors.amber,
        ),
        useMaterial3: true,
      ),
      home: const FirstRoute(),
    );
  }
}

// Renders the initial screen with a themed AppBar and two equally sized, icon-styled navigation buttons centered vertically.
class FirstRoute extends StatelessWidget {
  const FirstRoute({super.key});

  @override
  Widget build(BuildContext context) {
    const mainAppColor = Color.fromARGB(255, 40, 35, 140);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Registration App'),
        backgroundColor: mainAppColor,
        titleTextStyle: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 20,
          color: Colors.white,
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // App Icon/Logo
            const Icon(
              Icons.app_registration,
              size: 80,
              color: mainAppColor,
            ),
            const SizedBox(height: 20),

            // Descriptive Text
            const Text(
              'Welcome to the Registration Portal',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: mainAppColor,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Please select a registration type below.',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 50),

            // Buttons with Icons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // User Registration Button
                  Expanded(
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.person_add),
                      label: const Text('User Registration'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 150, 0, 0), // Background color
                        foregroundColor: Colors.white, // Text/Icon color
                        textStyle: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute<void>(
                            builder: (context) => const SecondRoute(),
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(width: 15),

                  // Product Registration Button
                  Expanded(
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.inventory_2),
                      label: const Text('Product Registration'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.amber, // Background color
                        foregroundColor: Colors.black87, // Text/Icon color
                        textStyle: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute<void>(
                            builder: (context) => const ThirdRoute(),
                          ),
                        );
                      },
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
}

// Defines two separate routes, SecondRoute for user form and ThirdRoute for product form, each with a consistently styled, centered AppBar.
class SecondRoute extends StatelessWidget {
  const SecondRoute({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Registration'),
        titleTextStyle: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 20,
          color: Colors.white,
        ),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: const FormScreen(),
    );
  }
}

class ThirdRoute extends StatelessWidget {
  const ThirdRoute({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Registration'),
        titleTextStyle: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 20,
          color: Colors.white,
        ),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: const ProductFormScreen(),
    );
  }
}