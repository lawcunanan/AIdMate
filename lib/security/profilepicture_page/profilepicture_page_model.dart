import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'profilepicture_page_widget.dart' show ProfilepicturePageWidget;
import 'package:flutter/material.dart';

class ProfilepicturePageModel
    extends FlutterFlowModel<ProfilepicturePageWidget> {
  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadImagelocal = false;
  FFUploadedFile uploadedLocalFile_uploadImagelocal =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  bool isDataUploading_uploadedimagefirebase = false;
  FFUploadedFile uploadedLocalFile_uploadedimagefirebase =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadedimagefirebase = '';

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
