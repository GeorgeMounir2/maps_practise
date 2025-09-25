import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:permission_handler/permission_handler.dart';

class UserLocationScreen extends StatefulWidget {
  const UserLocationScreen({super.key});

  @override
  State<UserLocationScreen> createState() => _UserLocationScreenState();
}

class _UserLocationScreenState extends State<UserLocationScreen> {
  LatLng? _currentPosition;
  final Set<Marker> _markers = {};
  MapController controller = MapController();

  @override
  void initState() {
    super.initState();
    _requestLocationPermission();
  }

  Future<void> _requestLocationPermission() async {
    final status = await Permission.location.request();
    if (status.isGranted) {
      _getCurrentLocation();
    }
  }

  Future<void> _getCurrentLocation() async {
    try {
      final position = await Geolocator.getCurrentPosition();
      _currentPosition = LatLng(position.latitude, position.longitude);
      _moveToCurrentLocation();
    } catch (e) {
      debugPrint('Error getting location: $e');
    }
  }

  void _moveToCurrentLocation() {
    if (_currentPosition != null) {
      setState(() {
        _markers.clear();
        _markers.add(
          Marker(
            point: _currentPosition!,
            builder: (context) => const Icon(Icons.pin_drop, size: 40),
          ),
        ); 
      });
      controller.move(_currentPosition!, 17);
    }   
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your Location')),
      body: FlutterMap(
        mapController: controller,
        options: MapOptions(
          center: _currentPosition ?? LatLng(30.125046231458466, 31.333758310758206),
          zoom: 15.0,  
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://api.maptiler.com/maps/streets/{z}/{x}/{y}.png?key=8u1U4zwYpEEAsYiIh5mu',
            subdomains: const ['a', 'b', 'c'],
            userAgentPackageName: 'com.example.maps_practise',
          ),
          MarkerLayer(markers: _markers.toList()),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _moveToCurrentLocation,
        child: const Icon(Icons.my_location),
      ),
    );
  }
}