import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'information_page_widget.dart' show InformationPageWidget;
import 'package:flutter/material.dart';

class InformationPageModel extends FlutterFlowModel<InformationPageWidget> {
  ///  Local state fields for this page.

  String? provinceCode;

  String? municipalCode;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for usFirstname widget.
  FocusNode? usFirstnameFocusNode;
  TextEditingController? usFirstnameTextController;
  String? Function(BuildContext, String?)? usFirstnameTextControllerValidator;
  String? _usFirstnameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'First name is required';
    }

    if (val.length < 1) {
      return 'Requires at least 1 characters.';
    }
    if (val.length > 40) {
      return 'Maximum 40 characters allowed, currently ${val.length}.';
    }

    return null;
  }

  // State field(s) for usLastname widget.
  FocusNode? usLastnameFocusNode;
  TextEditingController? usLastnameTextController;
  String? Function(BuildContext, String?)? usLastnameTextControllerValidator;
  String? _usLastnameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Last name is required';
    }

    if (val.length < 1) {
      return 'Requires at least 1 characters.';
    }
    if (val.length > 40) {
      return 'Maximum 40 characters allowed, currently ${val.length}.';
    }

    return null;
  }

  // State field(s) for usGender widget.
  String? usGenderValue;
  FormFieldController<String>? usGenderValueController;
  // State field(s) for usBirthdate widget.
  FocusNode? usBirthdateFocusNode;
  TextEditingController? usBirthdateTextController;
  String? Function(BuildContext, String?)? usBirthdateTextControllerValidator;
  DateTime? datePicked;
  // State field(s) for usHeight widget.
  FocusNode? usHeightFocusNode;
  TextEditingController? usHeightTextController;
  String? Function(BuildContext, String?)? usHeightTextControllerValidator;
  String? _usHeightTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Height is required';
    }

    if (val.length < 1) {
      return 'Requires at least 1 characters.';
    }
    if (val.length > 13) {
      return 'Maximum 13 characters allowed, currently ${val.length}.';
    }
    if (!RegExp('^\\d{1,3}\$').hasMatch(val)) {
      return 'Must be 1-3 digits';
    }
    return null;
  }

  // State field(s) for usWeight widget.
  FocusNode? usWeightFocusNode;
  TextEditingController? usWeightTextController;
  String? Function(BuildContext, String?)? usWeightTextControllerValidator;
  String? _usWeightTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Weight is required';
    }

    if (val.length < 1) {
      return 'Requires at least 1 characters.';
    }
    if (val.length > 10) {
      return 'Maximum 10 characters allowed, currently ${val.length}.';
    }
    if (!RegExp('^\\d{1,3}\$').hasMatch(val)) {
      return ' Must be 1-3 digits.';
    }
    return null;
  }

  // State field(s) for usBloodtype widget.
  String? usBloodtypeValue;
  FormFieldController<String>? usBloodtypeValueController;
  // State field(s) for usPhonenumer widget.
  FocusNode? usPhonenumerFocusNode;
  TextEditingController? usPhonenumerTextController;
  String? Function(BuildContext, String?)? usPhonenumerTextControllerValidator;
  String? _usPhonenumerTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Phone number is s required';
    }

    if (val.length > 13) {
      return 'Maximum 13 characters allowed, currently ${val.length}.';
    }
    if (!RegExp('^\\+63\\d{10}\$').hasMatch(val)) {
      return 'Must be a valid Philippine number.';
    }
    return null;
  }

  // State field(s) for usStreet widget.
  FocusNode? usStreetFocusNode;
  TextEditingController? usStreetTextController;
  String? Function(BuildContext, String?)? usStreetTextControllerValidator;
  // State field(s) for usProvince widget.
  String? usProvinceValue;
  FormFieldController<String>? usProvinceValueController;
  // State field(s) for usMunicipal widget.
  String? usMunicipalValue;
  FormFieldController<String>? usMunicipalValueController;
  // State field(s) for usBarangay widget.
  String? usBarangayValue;
  FormFieldController<String>? usBarangayValueController;

  @override
  void initState(BuildContext context) {
    usFirstnameTextControllerValidator = _usFirstnameTextControllerValidator;
    usLastnameTextControllerValidator = _usLastnameTextControllerValidator;
    usHeightTextControllerValidator = _usHeightTextControllerValidator;
    usWeightTextControllerValidator = _usWeightTextControllerValidator;
    usPhonenumerTextControllerValidator = _usPhonenumerTextControllerValidator;
  }

  @override
  void dispose() {
    usFirstnameFocusNode?.dispose();
    usFirstnameTextController?.dispose();

    usLastnameFocusNode?.dispose();
    usLastnameTextController?.dispose();

    usBirthdateFocusNode?.dispose();
    usBirthdateTextController?.dispose();

    usHeightFocusNode?.dispose();
    usHeightTextController?.dispose();

    usWeightFocusNode?.dispose();
    usWeightTextController?.dispose();

    usPhonenumerFocusNode?.dispose();
    usPhonenumerTextController?.dispose();

    usStreetFocusNode?.dispose();
    usStreetTextController?.dispose();
  }
}
