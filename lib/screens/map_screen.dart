import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:lovedate/screens/detail_screen.dart';
import 'package:lovedate/utils/screen_size.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final MapController _mapController = MapController();

  @override
  Widget build(BuildContext context) {
    // Markers list
    final List<Marker> markers = [
      Marker(
        point: LatLng(6.1419475424445045, 1.2200631679550384),
        height: AppMedia.height(context) * 0.2,
        width: AppMedia.width(context) * 0.2,
        child: GestureDetector(
          onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(name: "Joachim Pierre", image: "assets/images/pp3.png",job: "Chomeur",)));
          },
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 3),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 6,
                  offset: Offset(0, 2),
                ),
              ],
              image: DecorationImage(
                image: AssetImage("assets/images/pp3.png"),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ),
      Marker(
        point: LatLng(6.143309335838018, 1.221988854790898),
        height: AppMedia.height(context) * 0.2,
        width: AppMedia.width(context) * 0.2,
        child: GestureDetector(
          onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(name: "Paul Jean", image: "assets/images/pp1.png",job: "Serveur",)));
          },
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 3),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 6,
                  offset: Offset(0, 2),
                ),
              ],
              image: DecorationImage(
                image: AssetImage("assets/images/pp1.png"),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ),
      Marker(
        point: LatLng(6.141761030074146, 1.2205873331893082),
        height: AppMedia.height(context) * 0.2,
        width: AppMedia.width(context) * 0.2,
        child: GestureDetector(
          onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(name: "Kevin Hall", image: "assets/images/pp2.png",job: "Héritier",)));
          },
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 3),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 6,
                  offset: Offset(0, 2),
                ),
              ],
              image: DecorationImage(
                image: AssetImage("assets/images/pp2.png"),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: FlutterMap(
        mapController: _mapController,
        options: MapOptions(
          initialCenter: LatLng(6.1419475424445045, 1.2200631679550384),
          initialZoom: 15.0, // Changed from 8.0 to 15.0 for better view
          minZoom: 3.0,
          maxZoom: 18.0,
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://{s}.basemaps.cartocdn.com/light_all/{z}/{x}/{y}.png',
            subdomains: const ['a', 'b', 'c', 'd'],
            userAgentPackageName: 'com.example.app',
            maxZoom: 19,
          ),
          MarkerLayer(
            markers: markers,
          ),
        ],
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: 'zoom_in',
            mini: true,
            backgroundColor: Colors.white,
            onPressed: () {
              _mapController.move(
                _mapController.camera.center,
                _mapController.camera.zoom + 1,
              );
            },
            child: const Icon(Icons.add, color: Colors.black),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: 'zoom_out',
            mini: true,
            backgroundColor: Colors.white,
            onPressed: () {
              _mapController.move(
                _mapController.camera.center,
                _mapController.camera.zoom - 1,
              );
            },
            child: const Icon(Icons.remove, color: Colors.black),
          ),
        ],
      ),
    );
  }
}