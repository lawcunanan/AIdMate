import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 's_o_s_page_widget.dart' show SOSPageWidget;
import 'package:flutter/material.dart';

class SOSPageModel extends FlutterFlowModel<SOSPageWidget> {
  ///  Local state fields for this page.

  bool? isnotLoading = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - getUserInfo] action in SOSPage widget.
  String? collectionUser;
  // Stores action output result for [Custom Action - getUserInfo] action in SOSPage widget.
  String? collectionHealth;
  // Stores action output result for [Custom Action - getUserInfo] action in SOSPage widget.
  String? collectionContact;
  // Stores action output result for [Backend Call - API (AIdmate)] action in SOSPage widget.
  ApiCallResponse? sOSresponse;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
