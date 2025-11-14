import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'settings_page_widget.dart' show SettingsPageWidget;
import 'package:flutter/material.dart';

class SettingsPageModel extends FlutterFlowModel<SettingsPageWidget> {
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

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
