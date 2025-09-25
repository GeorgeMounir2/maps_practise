import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MarkersScreen extends StatefulWidget {
  const MarkersScreen({super.key});

  @override
  State<MarkersScreen> createState() => _MarkersScreenState();
}

class _MarkersScreenState extends State<MarkersScreen> {
  final Set<Marker> _markers = {};

  void _createMarkers(LatLng point) {
    setState(() {
      _markers.add(
        Marker(
          point: point,
          width: 80,
          height: 80,
          anchorPos: AnchorPos.align(AnchorAlign.center),
          builder: (ctx) => GestureDetector(
            onTap: () {
              final index = _markers.toList().indexWhere((m) => m.point == point);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Tapped marker #$index\nLat:${point.latitude.toStringAsFixed(5)} Lng:${point.longitude.toStringAsFixed(5)}')),
              );
              if(index >= 0) {
                _markers.removeWhere((m) => m.point == point);
              }
            },
            child: const Icon(Icons.pin_drop, size: 40),
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Markers Map')),
      body: FlutterMap(
        options: MapOptions(
          center: LatLng(30.125046231458466, 31.333758310758206),
          zoom: 13.0,  
          onTap: (tapPosition, point) => _createMarkers(point),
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
    );
  }
}