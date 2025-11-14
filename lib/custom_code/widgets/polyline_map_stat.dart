// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:google_maps_flutter/google_maps_flutter.dart' as google_maps;
import 'package:flutter_polyline_points/flutter_polyline_points.dart';

class PolylineMapStat extends StatefulWidget {
  const PolylineMapStat({
    super.key,
    this.width,
    this.height,
    required this.originLatitude,
    required this.originLongitude,
    required this.destinationLatitude,
    required this.destinationLongitude,
  });

  final double? width;
  final double? height;
  final double originLatitude;
  final double originLongitude;
  final double destinationLatitude;
  final double destinationLongitude;

  @override
  State<PolylineMapStat> createState() => _PolylineMapStatState();
}

class _PolylineMapStatState extends State<PolylineMapStat> {
  late google_maps.GoogleMapController _mapController;
  Set<google_maps.Polyline> _polylines = {};
  List<google_maps.LatLng> _polylineCoordinates = [];
  late google_maps.BitmapDescriptor originIcon;
  late google_maps.BitmapDescriptor destinationIcon;

  @override
  void initState() {
    super.initState();
    _fetchPolyline();
    _setMarkerIcons(); // Set the violet icon here
  }

  // Set the violet marker icons
  void _setMarkerIcons() {
    originIcon = google_maps.BitmapDescriptor.defaultMarkerWithHue(
      google_maps.BitmapDescriptor.hueViolet,
    );
    destinationIcon = google_maps.BitmapDescriptor.defaultMarkerWithHue(
        google_maps.BitmapDescriptor.hueBlue);
  }

  void _fetchPolyline() async {
    const overviewPolyline =
        "yb_xAwxkaVBFDDF@FCDE?IAC?AvCcBDL|@jBhA~B|@pBf@lA|@tBc@T_DxAuEdCwDjBeBwDaBaDqBaEoAgCkAcCSc@c@e@UUq@a@o@_@c@IuCi@sCk@eDm@a@Is@@I?CAq@JeB`@yFfA{@JkAZ_B\\eCp@eB\\i@@SEwBYgCg@}@EwAM{CQoC]e@CuC_@[?MHEIuAKQ_BEWEGOIc@EwCSiDWDcANmCHi@PoAHoA@}CzEl@WpDKtBpDl@L}AHw@";

    try {
      PolylinePoints polylinePoints = PolylinePoints();
      List<PointLatLng> decodedPolyline =
          polylinePoints.decodePolyline(overviewPolyline);

      if (decodedPolyline.isNotEmpty) {
        setState(() {
          _polylineCoordinates = decodedPolyline
              .map((point) =>
                  google_maps.LatLng(point.latitude, point.longitude))
              .toList();

          _polylines.add(
            google_maps.Polyline(
              polylineId: const google_maps.PolylineId('route'),
              points: _polylineCoordinates,
              color: Colors.blue,
              width: 7,
              jointType: google_maps.JointType.round,
              startCap: google_maps.Cap.roundCap,
              endCap: google_maps.Cap.squareCap,
              patterns: [
                google_maps.PatternItem.dash(30),
                google_maps.PatternItem.gap(10),
              ],
            ),
          );
        });
      }
    } catch (e) {
      print("Error fetching polyline: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width ?? double.infinity,
      height: widget.height ?? double.infinity,
      child: google_maps.GoogleMap(
        onMapCreated: (controller) {
          _mapController = controller;
        },
        initialCameraPosition: google_maps.CameraPosition(
          target:
              google_maps.LatLng(widget.originLatitude, widget.originLongitude),
          zoom: 12,
        ),
        polylines: _polylines,
        markers: {
          google_maps.Marker(
            markerId: const google_maps.MarkerId('origin'),
            position: google_maps.LatLng(
                widget.originLatitude, widget.originLongitude),
            icon: originIcon, // Set the origin icon to violet
            infoWindow: const google_maps.InfoWindow(
              title: 'Origin',
              snippet: 'Starting point',
            ),
          ),
          google_maps.Marker(
            markerId: const google_maps.MarkerId('destination'),
            position: google_maps.LatLng(
                widget.destinationLatitude, widget.destinationLongitude),
            icon: destinationIcon, // Set the destination icon to violet
            infoWindow: const google_maps.InfoWindow(
              title: 'Destination',
              snippet: 'Ending point',
            ),
          ),
        },
      ),
    );
  }
}
