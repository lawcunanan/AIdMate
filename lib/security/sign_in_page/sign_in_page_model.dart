import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'sign_in_page_widget.dart' show SignInPageWidget;
import 'package:flutter/material.dart';

class SignInPageModel extends FlutterFlowModel<SignInPageWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for usEmail widget.
  FocusNode? usEmailFocusNode;
  TextEditingController? usEmailTextController;
  String? Function(BuildContext, String?)? usEmailTextControllerValidator;
  // State field(s) for usPassword widget.
  FocusNode? usPasswordFocusNode;
  TextEditingController? usPasswordTextController;
  late bool usPasswordVisibility;
  String? Function(BuildContext, String?)? usPasswordTextControllerValidator;
  // Stores action output result for [Firestore Query - Query a collection] action in btnSignin widget.
  int? usContact;

  @override
  void initState(BuildContext context) {
    usPasswordVisibility = false;
  }

  @override
  void dispose() {
    usEmailFocusNode?.dispose();
    usEmailTextController?.dispose();

    usPasswordFocusNode?.dispose();
    usPasswordTextController?.dispose();
  }
}
