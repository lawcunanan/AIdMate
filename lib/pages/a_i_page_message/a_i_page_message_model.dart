import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'a_i_page_message_widget.dart' show AIPageMessageWidget;
import 'package:flutter/material.dart';

class AIPageMessageModel extends FlutterFlowModel<AIPageMessageWidget> {
  ///  Local state fields for this page.

  List<dynamic> chatHistory = [];
  void addToChatHistory(dynamic item) => chatHistory.add(item);
  void removeFromChatHistory(dynamic item) => chatHistory.remove(item);
  void removeAtIndexFromChatHistory(int index) => chatHistory.removeAt(index);
  void insertAtIndexInChatHistory(int index, dynamic item) =>
      chatHistory.insert(index, item);
  void updateChatHistoryAtIndex(int index, Function(dynamic) updateFn) =>
      chatHistory[index] = updateFn(chatHistory[index]);

  bool? isLoading = true;

  List<dynamic> chatHistoryMap = [];
  void addToChatHistoryMap(dynamic item) => chatHistoryMap.add(item);
  void removeFromChatHistoryMap(dynamic item) => chatHistoryMap.remove(item);
  void removeAtIndexFromChatHistoryMap(int index) =>
      chatHistoryMap.removeAt(index);
  void insertAtIndexInChatHistoryMap(int index, dynamic item) =>
      chatHistoryMap.insert(index, item);
  void updateChatHistoryMapAtIndex(int index, Function(dynamic) updateFn) =>
      chatHistoryMap[index] = updateFn(chatHistoryMap[index]);

  LatLng? currentLocation;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Custom Action - getUserInfo] action in AIPageMessage widget.
  String? collectionUser;
  // Stores action output result for [Custom Action - getUserInfo] action in AIPageMessage widget.
  String? collectionHealth;
  // Stores action output result for [Custom Action - getUserInfo] action in AIPageMessage widget.
  String? collectionContact;
  // Stores action output result for [Backend Call - API (AIdmate)] action in AIPageMessage widget.
  ApiCallResponse? chatForward;
  // Stores action output result for [Backend Call - API (AIdmate)] action in Icon widget.
  ApiCallResponse? reStart;
  // Stores action output result for [Backend Call - API (AIdmate)] action in Container widget.
  ApiCallResponse? chatStored;
  // Stores action output result for [Backend Call - API (AIdmateMAP)] action in Container widget.
  ApiCallResponse? resultMapstored;
  // Stores action output result for [Backend Call - API (AIdmateCurrentlocationMAP)] action in Container widget.
  ApiCallResponse? currentLocstored;
  // State field(s) for usMessage widget.
  FocusNode? usMessageFocusNode;
  TextEditingController? usMessageTextController;
  String? Function(BuildContext, String?)? usMessageTextControllerValidator;
  // Stores action output result for [Backend Call - API (AIdmate)] action in IconButton widget.
  ApiCallResponse? mainChat;
  // Stores action output result for [Backend Call - API (AIdmateMAP)] action in IconButton widget.
  ApiCallResponse? resultMapmain;
  // Stores action output result for [Backend Call - API (AIdmateCurrentlocationMAP)] action in IconButton widget.
  ApiCallResponse? currentLomain;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    usMessageFocusNode?.dispose();
    usMessageTextController?.dispose();
  }
}
