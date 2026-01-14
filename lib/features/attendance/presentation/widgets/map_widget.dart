import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:latlong2/latlong.dart';

class MapWidget extends StatelessWidget {
  const MapWidget({
    super.key,
    required MapController mapController,
    required LatLng currentPosition,
    LatLng? radiusPosition,
  }) : _mapController = mapController,
       _currentPosition = currentPosition,
       _radiusPosition = radiusPosition;

  final MapController _mapController;
  final LatLng _currentPosition;
  final LatLng? _radiusPosition;

  @override
  Widget build(BuildContext context) {
    return FlutterMap(
      mapController: _mapController,
      options: MapOptions(
        initialZoom: 17.5,
        minZoom: 10,
        maxZoom: 19,
        initialCenter: _currentPosition,
      ),
      children: [
        TileLayer(
          minZoom: 10,
          maxZoom: 19,

          fallbackUrl: 'http://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
          urlTemplate: 'http://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
          subdomains: const ['a', 'b', 'c'],
        ),
        MarkerLayer(
          rotate: true,
          markers: [
            Marker(
              point: _currentPosition,
              child: Center(child: Icon(Icons.place, size: 28.sp)),
            ),
            if (_radiusPosition != null)
              Marker(
                width: 100.0,
                height: 100.0,
                point: LatLng(
                  _radiusPosition.latitude,
                  _radiusPosition.longitude,
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.blue.withValues(alpha: 0.3),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
