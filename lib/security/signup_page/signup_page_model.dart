import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'signup_page_widget.dart' show SignupPageWidget;
import 'package:flutter/material.dart';

class SignupPageModel extends FlutterFlowModel<SignupPageWidget> {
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

    if (val.length < 1) {
      return 'Requires at least 1 characters.';
    }

    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return 'Has to be a valid email address.';
    }
    return null;
  }

  // State field(s) for usPassword widget.
  FocusNode? usPasswordFocusNode;
  TextEditingController? usPasswordTextController;
  late bool usPasswordVisibility;
  String? Function(BuildContext, String?)? usPasswordTextControllerValidator;
  String? _usPasswordTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Password is required';
    }

    if (!RegExp(
            '^(?=.*[a-z])(?=.*[A-Z])(?=.*\\d)(?=.*[@\$!%*?&#])[A-Za-z\\d@\$!%*?&#]{8,}\$')
        .hasMatch(val)) {
      return 'Must be 8 characters with uppercase, lowercase, number, and special character.';
    }
    return null;
  }

  // State field(s) for usConfirm widget.
  FocusNode? usConfirmFocusNode;
  TextEditingController? usConfirmTextController;
  late bool usConfirmVisibility;
  String? Function(BuildContext, String?)? usConfirmTextControllerValidator;
  String? _usConfirmTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Confirm Password is required';
    }

    return null;
  }

  // State field(s) for Privacy widget.
  bool? privacyValue;

  @override
  void initState(BuildContext context) {
    usEmailTextControllerValidator = _usEmailTextControllerValidator;
    usPasswordVisibility = false;
    usPasswordTextControllerValidator = _usPasswordTextControllerValidator;
    usConfirmVisibility = false;
    usConfirmTextControllerValidator = _usConfirmTextControllerValidator;
  }

  @override
  void dispose() {
    usEmailFocusNode?.dispose();
    usEmailTextController?.dispose();

    usPasswordFocusNode?.dispose();
    usPasswordTextController?.dispose();

    usConfirmFocusNode?.dispose();
    usConfirmTextController?.dispose();
  }
}
