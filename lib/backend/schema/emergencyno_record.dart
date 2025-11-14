import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class EmergencynoRecord extends FirestoreRecord {
  EmergencynoRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "em_name" field.
  String? _emName;
  String get emName => _emName ?? '';
  bool hasEmName() => _emName != null;

  // "em_number" field.
  String? _emNumber;
  String get emNumber => _emNumber ?? '';
  bool hasEmNumber() => _emNumber != null;

  // "em_timestamp" field.
  DateTime? _emTimestamp;
  DateTime? get emTimestamp => _emTimestamp;
  bool hasEmTimestamp() => _emTimestamp != null;

  // "em_UserREF" field.
  DocumentReference? _emUserREF;
  DocumentReference? get emUserREF => _emUserREF;
  bool hasEmUserREF() => _emUserREF != null;

  // "em_status" field.
  String? _emStatus;
  String get emStatus => _emStatus ?? '';
  bool hasEmStatus() => _emStatus != null;

  void _initializeFields() {
    _emName = snapshotData['em_name'] as String?;
    _emNumber = snapshotData['em_number'] as String?;
    _emTimestamp = snapshotData['em_timestamp'] as DateTime?;
    _emUserREF = snapshotData['em_UserREF'] as DocumentReference?;
    _emStatus = snapshotData['em_status'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('emergencyno');

  static Stream<EmergencynoRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => EmergencynoRecord.fromSnapshot(s));

  static Future<EmergencynoRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => EmergencynoRecord.fromSnapshot(s));

  static EmergencynoRecord fromSnapshot(DocumentSnapshot snapshot) =>
      EmergencynoRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static EmergencynoRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      EmergencynoRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'EmergencynoRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is EmergencynoRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createEmergencynoRecordData({
  String? emName,
  String? emNumber,
  DateTime? emTimestamp,
  DocumentReference? emUserREF,
  String? emStatus,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'em_name': emName,
      'em_number': emNumber,
      'em_timestamp': emTimestamp,
      'em_UserREF': emUserREF,
      'em_status': emStatus,
    }.withoutNulls,
  );

  return firestoreData;
}

class EmergencynoRecordDocumentEquality implements Equality<EmergencynoRecord> {
  const EmergencynoRecordDocumentEquality();

  @override
  bool equals(EmergencynoRecord? e1, EmergencynoRecord? e2) {
    return e1?.emName == e2?.emName &&
        e1?.emNumber == e2?.emNumber &&
        e1?.emTimestamp == e2?.emTimestamp &&
        e1?.emUserREF == e2?.emUserREF &&
        e1?.emStatus == e2?.emStatus;
  }

  @override
  int hash(EmergencynoRecord? e) => const ListEquality().hash(
      [e?.emName, e?.emNumber, e?.emTimestamp, e?.emUserREF, e?.emStatus]);

  @override
  bool isValidKey(Object? o) => o is EmergencynoRecord;
}
