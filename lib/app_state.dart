import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _bell = prefs.getBool('ff_bell') ?? _bell;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  bool _bell = false;
  bool get bell => _bell;
  set bell(bool value) {
    _bell = value;
    prefs.setBool('ff_bell', value);
  }

  List<dynamic> _Contact = [];
  List<dynamic> get Contact => _Contact;
  set Contact(List<dynamic> value) {
    _Contact = value;
  }

  void addToContact(dynamic value) {
    Contact.add(value);
  }

  void removeFromContact(dynamic value) {
    Contact.remove(value);
  }

  void removeAtIndexFromContact(int index) {
    Contact.removeAt(index);
  }

  void updateContactAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    Contact[index] = updateFn(_Contact[index]);
  }

  void insertAtIndexInContact(int index, dynamic value) {
    Contact.insert(index, value);
  }

  List<dynamic> _Health = [];
  List<dynamic> get Health => _Health;
  set Health(List<dynamic> value) {
    _Health = value;
  }

  void addToHealth(dynamic value) {
    Health.add(value);
  }

  void removeFromHealth(dynamic value) {
    Health.remove(value);
  }

  void removeAtIndexFromHealth(int index) {
    Health.removeAt(index);
  }

  void updateHealthAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    Health[index] = updateFn(_Health[index]);
  }

  void insertAtIndexInHealth(int index, dynamic value) {
    Health.insert(index, value);
  }

  List<dynamic> _Chat = [
    jsonDecode('{\"title\":\"Hospital\",\"message\":\"Hospitals near me\"}'),
    jsonDecode(
        '{\"title\":\"Current Location\",\"message\":\"What is my current location\"}'),
    jsonDecode(
        '{\"title\":\"Health information\",\"message\":\"Show my health information\"}')
  ];
  List<dynamic> get Chat => _Chat;
  set Chat(List<dynamic> value) {
    _Chat = value;
  }

  void addToChat(dynamic value) {
    Chat.add(value);
  }

  void removeFromChat(dynamic value) {
    Chat.remove(value);
  }

  void removeAtIndexFromChat(int index) {
    Chat.removeAt(index);
  }

  void updateChatAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    Chat[index] = updateFn(_Chat[index]);
  }

  void insertAtIndexInChat(int index, dynamic value) {
    Chat.insert(index, value);
  }

  List<dynamic> _Forward = [
    jsonDecode(
        '{\"title\":\"I\'m feeling bad\",\"message\":\"I feel terrible. What should I do?\",\"icon\":\"sadTear\",\"color\":\"#FF5963\"}'),
    jsonDecode(
        '{\"title\":\"What boosts immunity?\",\"message\":\"What foods can strengthen my immune system?\",\"icon\":\"soup_kitchen_outlined\",\"color\":\"#FFB74D\"}'),
    jsonDecode(
        '{\"title\":\"When to worry about a cough?\",\"message\":\"I have a cough that won\'t go away. Should I be worried?\",\"icon\":\"headSideCough\",\"color\":\"#2196F3\"}'),
    jsonDecode(
        '{\"title\":\"How to improve sleep naturally?\",\"message\":\"How can I sleep better naturally?\",\"icon\":\"bed\",\"color\":\"#81C784\"}'),
    jsonDecode(
        '{\"title\":\"I have an injury\",\"message\":\"I got hurt. What should I do to treat it?\",\"icon\":\"injured\",\"color\":\"#FFC107\"}'),
    jsonDecode(
        '{\"title\":\"How to manage stress?\",\"message\":\"I feel anxious. Any tips to calm down?\",\"icon\":\"sadCry\",\"color\":\"#FF4081\"}')
  ];
  List<dynamic> get Forward => _Forward;
  set Forward(List<dynamic> value) {
    _Forward = value;
  }

  void addToForward(dynamic value) {
    Forward.add(value);
  }

  void removeFromForward(dynamic value) {
    Forward.remove(value);
  }

  void removeAtIndexFromForward(int index) {
    Forward.removeAt(index);
  }

  void updateForwardAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    Forward[index] = updateFn(_Forward[index]);
  }

  void insertAtIndexInForward(int index, dynamic value) {
    Forward.insert(index, value);
  }

  bool _isOpen = false;
  bool get isOpen => _isOpen;
  set isOpen(bool value) {
    _isOpen = value;
  }

  String _talk = '';
  String get talk => _talk;
  set talk(String value) {
    _talk = value;
  }

  dynamic _speech =
      jsonDecode('{\"talk\":null,\"status\":null,\"error\":null}');
  dynamic get speech => _speech;
  set speech(dynamic value) {
    _speech = value;
  }

  LatLng? _current = LatLng(14.9604903, 120.8927523);
  LatLng? get current => _current;
  set current(LatLng? value) {
    _current = value;
  }

  String _APIKeyMap = 'AIzaSyBSuM0gasq8V1HSggsnFWbmuZNSz0V5C88';
  String get APIKeyMap => _APIKeyMap;
  set APIKeyMap(String value) {
    _APIKeyMap = value;
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
