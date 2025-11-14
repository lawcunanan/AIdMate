import '/flutter_flow/flutter_flow_util.dart';
import 'registercontact_widget.dart' show RegistercontactWidget;
import 'package:flutter/material.dart';

class RegistercontactModel extends FlutterFlowModel<RegistercontactWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for usContactname widget.
  FocusNode? usContactnameFocusNode;
  TextEditingController? usContactnameTextController;
  String? Function(BuildContext, String?)? usContactnameTextControllerValidator;
  String? _usContactnameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Name is required';
    }

    if (val.length < 1) {
      return 'Requires at least 1 characters.';
    }
    if (val.length > 40) {
      return 'Maximum 40 characters allowed, currently ${val.length}.';
    }

    return null;
  }

  // State field(s) for usPhonenumber widget.
  FocusNode? usPhonenumberFocusNode;
  TextEditingController? usPhonenumberTextController;
  String? Function(BuildContext, String?)? usPhonenumberTextControllerValidator;
  String? _usPhonenumberTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Phone number is required';
    }

    if (val.length < 1) {
      return 'Requires at least 1 characters.';
    }
    if (val.length > 13) {
      return 'Maximum 13 characters allowed, currently ${val.length}.';
    }
    if (!RegExp('^\\+63\\d{10}\$').hasMatch(val)) {
      return 'Must be a valid Philippine number.';
    }
    return null;
  }

  @override
  void initState(BuildContext context) {
    usContactnameTextControllerValidator =
        _usContactnameTextControllerValidator;
    usPhonenumberTextControllerValidator =
        _usPhonenumberTextControllerValidator;
  }

  @override
  void dispose() {
    usContactnameFocusNode?.dispose();
    usContactnameTextController?.dispose();

    usPhonenumberFocusNode?.dispose();
    usPhonenumberTextController?.dispose();
  }
}
