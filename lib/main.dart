import 'package:flutter/material.dart';
import 'screens/basic_map_screen.dart';
import 'screens/markers_screen.dart';
import 'screens/user_location_screen.dart';
import 'screens/polyline_screen.dart';
import 'screens/polygon_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Maps Practice',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const BasicMapScreen(),
    const MarkersScreen(),
    const UserLocationScreen(),
    const PolylineScreen(),
    const PolygonScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.map), label: 'Basic'),
          BottomNavigationBarItem(icon: Icon(Icons.place), label: 'Markers'),
          BottomNavigationBarItem(icon: Icon(Icons.my_location), label: 'Location'),
          BottomNavigationBarItem(icon: Icon(Icons.timeline), label: 'Polyline'),
          BottomNavigationBarItem(icon: Icon(Icons.pentagon), label: 'Polygon'),
        ],
      ),
    );
  }
}