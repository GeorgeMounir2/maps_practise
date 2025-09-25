
import 'package:latlong2/latlong.dart';

class MapConstants {
  static LatLng cairoLocation = LatLng(30.0444, 31.2357);
  static LatLng alexandriaLocation = LatLng(31.2001, 29.9187);
  
  static const double defaultZoom = 12.0;
  
  static Map<String, LatLng> famousPlaces = {
    'Egyptian Museum': LatLng(30.0478, 31.2336),
    'Pyramids of Giza': LatLng(29.9792, 31.1342),
    'Cairo Tower': LatLng(30.0459, 31.2243),
  };
}