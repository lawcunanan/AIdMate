import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'registerhealth_widget.dart' show RegisterhealthWidget;
import 'package:flutter/material.dart';

class RegisterhealthModel extends FlutterFlowModel<RegisterhealthWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for usHealthtype widget.
  String? usHealthtypeValue;
  FormFieldController<String>? usHealthtypeValueController;
  // State field(s) for usHealthname widget.
  FocusNode? usHealthnameFocusNode;
  TextEditingController? usHealthnameTextController;
  String? Function(BuildContext, String?)? usHealthnameTextControllerValidator;
  String? _usHealthnameTextControllerValidator(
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

  // State field(s) for usHealthdescription widget.
  FocusNode? usHealthdescriptionFocusNode;
  TextEditingController? usHealthdescriptionTextController;
  String? Function(BuildContext, String?)?
      usHealthdescriptionTextControllerValidator;
  String? _usHealthdescriptionTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Description is required';
    }

    if (val.length < 1) {
      return 'Requires at least 1 characters.';
    }
    if (val.length > 250) {
      return 'Maximum 250 characters allowed, currently ${val.length}.';
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    usHealthnameTextControllerValidator = _usHealthnameTextControllerValidator;
    usHealthdescriptionTextControllerValidator =
        _usHealthdescriptionTextControllerValidator;
  }

  @override
  void dispose() {
    usHealthnameFocusNode?.dispose();
    usHealthnameTextController?.dispose();

    usHealthdescriptionFocusNode?.dispose();
    usHealthdescriptionTextController?.dispose();
  }
}
