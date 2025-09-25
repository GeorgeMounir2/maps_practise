import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../utils/constants.dart';

class PolylineScreen extends StatefulWidget {
  const PolylineScreen({super.key});

  @override
  State<PolylineScreen> createState() => _PolylineScreenState();
}

class _PolylineScreenState extends State<PolylineScreen> {
  final Set<LatLng> _polylines = {};

  void _createPolyline(LatLng point) {
    setState(() {
      _polylines.add(point);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cairo to Alexandria Route')),
      body: FlutterMap(
        options: MapOptions(
          center: MapConstants.cairoLocation,
          zoom: 15.0,  
          onTap: (tapPosition, point) => _createPolyline(point),
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://api.maptiler.com/maps/streets/{z}/{x}/{y}.png?key=8u1U4zwYpEEAsYiIh5mu',
            subdomains: const ['a', 'b', 'c'],
            userAgentPackageName: 'com.example.maps_practise',
          ),
          PolylineLayer(
            polylines: [
              Polyline(points: _polylines.toList(), color: Colors.blue, strokeWidth: 4),
            ],
          ),
        ],
      ),
    );
  }
}