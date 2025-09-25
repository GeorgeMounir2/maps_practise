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


// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';

// void main() => runApp(const MyMapApp());

// class MyMapApp extends StatelessWidget {
//   const MyMapApp({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       title: 'OSM Map Demo',
//       home: MapDemoScreen(),
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }

// class MapDemoScreen extends StatefulWidget {
//   const MapDemoScreen({super.key});
//   @override
//   State<MapDemoScreen> createState() => _MapDemoScreenState();
// }

// class _MapDemoScreenState extends State<MapDemoScreen> {
//   final MapController _mapController = MapController();
//   final List<Marker> _markers = [];
//   final List<LatLng> _polylinePoints = [];
//   final List<LatLng> _polygonPoints = [
//     LatLng(30.0444, 31.2357),
//     LatLng(30.0500, 31.2400),
//     LatLng(30.0480, 31.2300),
//   ];

//   static final LatLng _initialCenter = LatLng(30.0444, 31.2357);

//   void _onTapMapTap(TapPosition tapPos, LatLng latlng) {
//     setState(() {
//       _markers.add(
//         Marker(
//           width: 80,
//           height: 80,
//           point: latlng,
//           builder: (ctx) => GestureDetector(
//             onTap: () {
//               final index = _markers.indexWhere((m) => m.point == latlng);
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(content: Text('Tapped marker #$index\nLat:${latlng.latitude.toStringAsFixed(5)} Lng:${latlng.longitude.toStringAsFixed(5)}')),
//               );
//             },
//             child: const Icon(Icons.pin_drop, size: 40),
//           ),
//         ),
//       );
//     });
//   }

//   void _addPolylinePoint() {
//     setState(() {
//       // Add current center as polyline point
//       _polylinePoints.add(_mapController.center);
//       _polylinePoints.add(_mapController.pointToLatLng(const CustomPoint(30.2352, 31.4363))!);
//     });
//   }

//   void _clearAll() {
//     setState(() {
//       _markers.clear();
//       _polylinePoints.clear();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('OpenStreetMap Practice'),
//         actions: [
//           IconButton(onPressed: _addPolylinePoint, icon: const Icon(Icons.timeline)),
//           IconButton(onPressed: _clearAll, icon: const Icon(Icons.clear)),
//         ],
//       ),
//       body: FlutterMap(
//         mapController: _mapController,
//         options: MapOptions(
//           center: _initialCenter,
//           zoom: 13,
//           onTap: _onTapMapTap,
//         ),
//         children: [
//           TileLayer(
//             urlTemplate: 'https://api.maptiler.com/maps/streets/{z}/{x}/{y}.png?key=8u1U4zwYpEEAsYiIh5mu',
//             subdomains: const ['a', 'b', 'c'],
//             userAgentPackageName: 'com.example.maps_practise',
//           ),
//           // Markers layer
//           MarkerLayer(markers: _markers),
//           // Polyline layer
//           PolylineLayer(
//             polylines: [
//               Polyline(points: _polylinePoints, color: Colors.blue, strokeWidth: 4),
//             ],
//           ),
//           // Polygon layer
//           PolygonLayer(
//             polygons: [
//               Polygon(points: _polygonPoints, color: Colors.green.withOpacity(0.3), borderColor: Colors.green, borderStrokeWidth: 2),
//             ],
//           ),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton.extended(
//         onPressed: () {
//           // move camera to first marker or initial center
//           if (_markers.isNotEmpty) {
//             _mapController.move(_markers.last.point, 15);
//           } else {
//             _mapController.move(_initialCenter, 13);
//           }
//         },
//         label: const Text('Center'),
//         icon: const Icon(Icons.my_location),
//       ),
//     );
//   }
// }
