import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'updateprofile_widget.dart' show UpdateprofileWidget;
import 'package:flutter/material.dart';

class UpdateprofileModel extends FlutterFlowModel<UpdateprofileWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  bool isDataUploading_uploadDataQ1t = false;
  FFUploadedFile uploadedLocalFile_uploadDataQ1t =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // State field(s) for usFirstname widget.
  FocusNode? usFirstnameFocusNode;
  TextEditingController? usFirstnameTextController;
  String? Function(BuildContext, String?)? usFirstnameTextControllerValidator;
  String? _usFirstnameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'us_fname is required';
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
      return 'us_lname is required';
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
      return 'us_height is required';
    }

    return null;
  }

  // State field(s) for usWeight widget.
  FocusNode? usWeightFocusNode;
  TextEditingController? usWeightTextController;
  String? Function(BuildContext, String?)? usWeightTextControllerValidator;
  String? _usWeightTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'us_weight is required';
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
      return 'phone_number is required';
    }

    return null;
  }

  bool isDataUploading_uploadData98q = false;
  FFUploadedFile uploadedLocalFile_uploadData98q =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadData98q = '';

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
  }
}
