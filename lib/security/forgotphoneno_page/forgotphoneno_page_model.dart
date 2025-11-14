import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'forgotphoneno_page_widget.dart' show ForgotphonenoPageWidget;
import 'package:flutter/material.dart';

class ForgotphonenoPageModel extends FlutterFlowModel<ForgotphonenoPageWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for usEmail widget.
  FocusNode? usEmailFocusNode;
  TextEditingController? usEmailTextController;
  String? Function(BuildContext, String?)? usEmailTextControllerValidator;
  String? _usEmailTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Email is required';
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    usEmailTextControllerValidator = _usEmailTextControllerValidator;
  }

  @override
  void dispose() {
    usEmailFocusNode?.dispose();
    usEmailTextController?.dispose();
  }
}
