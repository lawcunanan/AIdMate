import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'contact_em_page_widget.dart' show ContactEmPageWidget;
import 'package:flutter/material.dart';

class ContactEmPageModel extends FlutterFlowModel<ContactEmPageWidget> {
  ///  Local state fields for this page.

  List<dynamic> contacts = [];
  void addToContacts(dynamic item) => contacts.add(item);
  void removeFromContacts(dynamic item) => contacts.remove(item);
  void removeAtIndexFromContacts(int index) => contacts.removeAt(index);
  void insertAtIndexInContacts(int index, dynamic item) =>
      contacts.insert(index, item);
  void updateContactsAtIndex(int index, Function(dynamic) updateFn) =>
      contacts[index] = updateFn(contacts[index]);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
