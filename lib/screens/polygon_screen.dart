import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class PolygonScreen extends StatefulWidget {
  const PolygonScreen({super.key});

  @override
  State<PolygonScreen> createState() => _PolygonScreenState();
}

class _PolygonScreenState extends State<PolygonScreen> {
  final Set<LatLng> _polygons = {
    LatLng(30.0501, 31.2384),
  };

  @override
  void initState() {
    super.initState();
    _createPolygon();
  }

  void _createPolygon() {
    _polygons.add(LatLng(30.0471, 31.2311));
    _polygons.add(LatLng(30.0435, 31.2321));
    _polygons.add(LatLng(30.0444, 31.2411));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Downtown Cairo Area')),
      body: FlutterMap(
        options: MapOptions(
          center: LatLng(30.0435, 31.2321),
          zoom: 15.0,  
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://api.maptiler.com/maps/streets/{z}/{x}/{y}.png?key=8u1U4zwYpEEAsYiIh5mu',
            subdomains: const ['a', 'b', 'c'],
            userAgentPackageName: 'com.example.maps_practise',
          ),
          PolygonLayer(
            polygons: [
              Polygon(points: _polygons.toList(), color: Colors.green.withValues(alpha: 0.7), borderColor: Colors.black, borderStrokeWidth: 2),
            ],
          ),
        ],
      ),
    );
  }
}