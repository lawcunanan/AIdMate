import '/backend/api_requests/api_calls.dart';
import '/components/appbar/appbar_widget.dart';
import '/flutter_flow/flutter_flow_google_map.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'map_page_widget.dart' show MapPageWidget;
import 'package:flutter/material.dart';

class MapPageModel extends FlutterFlowModel<MapPageWidget> {
  ///  Local state fields for this page.

  double? lat;

  double? lng;

  LatLng? currentLocation;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (AIdmatePlacedetailsMAP)] action in MapPage widget.
  ApiCallResponse? paramHospitaldetails;
  // State field(s) for GoogleMap widget.
  LatLng? googleMapsCenter;
  final googleMapsController = Completer<GoogleMapController>();
  // Stores action output result for [Backend Call - API (AIdmateMAP)] action in Button widget.
  ApiCallResponse? resultMap;
  // Stores action output result for [Backend Call - API (AIdmatePlacedetailsMAP)] action in Container widget.
  ApiCallResponse? placeDetails;
  // Model for appbar component.
  late AppbarModel appbarModel;

  @override
  void initState(BuildContext context) {
    appbarModel = createModel(context, () => AppbarModel());
  }

  @override
  void dispose() {
    appbarModel.dispose();
  }
}
