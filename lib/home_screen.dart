import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late GoogleMapController _googleMapController;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Google Maps App"),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: LatLng(23.00123980987346, 90.15904422275779),
          zoom: 14
        ),
        onMapCreated: (GoogleMapController controller){
          _googleMapController = controller;

        },
        onTap: (LatLng latLang){
          print(latLang);
        },
        myLocationEnabled: true,
        zoomControlsEnabled: true,
        myLocationButtonEnabled: true,
        polylines: <Polyline>{
          Polyline(polylineId: PolylineId('sample'),
          color: Colors.pink,
            width: 15,
            onTap: (){
            print("Tap on Polyline");
            },
            jointType: JointType.round,
            points: [
              LatLng(),
            ],

          ),
        },
        circles: <Circle>{
          Circle(
            circleId: CircleId("brta-circle"),
            radius: 200,
            center: LatLng(latitude, longitude),
            strokeWidth: 5,
            strokeColor: Colors.blue,
            fillColor: Colors.yellow.withValues(alpha: 0.2)
          )
        },
        polygons: <Polygon>{
          Polygon(polygonId: PolygonId("Polygone-id"),
              fillColor: Colors.blueAccent,
              visible: true,
            points: [
              LatLng(latitude, longitude);
            ],

          ),

        },
      markers: <Marker>{
    Marker(markerId: MarkerId("marker-id"),
    position: LatLng(latitude, longitude),
    infoWindow: InfoWindow(title: "Abc-Building"),
    icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),draggable: true,
    onDragStart: (LatLng startLatLng){
    print("Start at $startLatLng");

    },
    onDrag: (LatLng startLatLng){
    print("On at $startLatLng");


    },
    onDragEnd: (LatLng endLatLng){
      print("end at $endLatLng");
    }
    ),
    },
      ),
    );
  }
}
