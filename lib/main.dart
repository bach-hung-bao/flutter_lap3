import 'package:flutter/material.dart';
import 'screens/screen1_name.dart';
import 'screens/screen2_calculator.dart';
import 'screens/screen3_email.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const NameScreen(),
    const CalculatorScreen(),
    const EmailScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ứng dụng Tab Bar"),
      ),
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Tên",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: "Tính toán",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.email),
            label: "Email",
          ),
        ],
      ),
    );
  }
}
