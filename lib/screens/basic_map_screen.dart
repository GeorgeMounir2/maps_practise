import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class BasicMapScreen extends StatelessWidget {
  const BasicMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Basic Map')),
      body: FlutterMap(
        options: MapOptions(
          center: LatLng(30.125046231458466, 31.333758310758206),
          zoom: 13.0,  
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://api.maptiler.com/maps/streets/{z}/{x}/{y}.png?key=8u1U4zwYpEEAsYiIh5mu',
            subdomains: const ['a', 'b', 'c'],
            userAgentPackageName: 'com.example.maps_practise',
          ),
        ],
      ),
    );
  }
}