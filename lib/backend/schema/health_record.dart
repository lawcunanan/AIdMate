import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class HealthRecord extends FirestoreRecord {
  HealthRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "he_name" field.
  String? _heName;
  String get heName => _heName ?? '';
  bool hasHeName() => _heName != null;

  // "he_description" field.
  String? _heDescription;
  String get heDescription => _heDescription ?? '';
  bool hasHeDescription() => _heDescription != null;

  // "he_timestamp" field.
  DateTime? _heTimestamp;
  DateTime? get heTimestamp => _heTimestamp;
  bool hasHeTimestamp() => _heTimestamp != null;

  // "he_status" field.
  String? _heStatus;
  String get heStatus => _heStatus ?? '';
  bool hasHeStatus() => _heStatus != null;

  // "he_UserREF" field.
  DocumentReference? _heUserREF;
  DocumentReference? get heUserREF => _heUserREF;
  bool hasHeUserREF() => _heUserREF != null;

  // "he_type" field.
  String? _heType;
  String get heType => _heType ?? '';
  bool hasHeType() => _heType != null;

  void _initializeFields() {
    _heName = snapshotData['he_name'] as String?;
    _heDescription = snapshotData['he_description'] as String?;
    _heTimestamp = snapshotData['he_timestamp'] as DateTime?;
    _heStatus = snapshotData['he_status'] as String?;
    _heUserREF = snapshotData['he_UserREF'] as DocumentReference?;
    _heType = snapshotData['he_type'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('health');

  static Stream<HealthRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => HealthRecord.fromSnapshot(s));

  static Future<HealthRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => HealthRecord.fromSnapshot(s));

  static HealthRecord fromSnapshot(DocumentSnapshot snapshot) => HealthRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static HealthRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      HealthRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'HealthRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is HealthRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createHealthRecordData({
  String? heName,
  String? heDescription,
  DateTime? heTimestamp,
  String? heStatus,
  DocumentReference? heUserREF,
  String? heType,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'he_name': heName,
      'he_description': heDescription,
      'he_timestamp': heTimestamp,
      'he_status': heStatus,
      'he_UserREF': heUserREF,
      'he_type': heType,
    }.withoutNulls,
  );

  return firestoreData;
}

class HealthRecordDocumentEquality implements Equality<HealthRecord> {
  const HealthRecordDocumentEquality();

  @override
  bool equals(HealthRecord? e1, HealthRecord? e2) {
    return e1?.heName == e2?.heName &&
        e1?.heDescription == e2?.heDescription &&
        e1?.heTimestamp == e2?.heTimestamp &&
        e1?.heStatus == e2?.heStatus &&
        e1?.heUserREF == e2?.heUserREF &&
        e1?.heType == e2?.heType;
  }

  @override
  int hash(HealthRecord? e) => const ListEquality().hash([
        e?.heName,
        e?.heDescription,
        e?.heTimestamp,
        e?.heStatus,
        e?.heUserREF,
        e?.heType
      ]);

  @override
  bool isValidKey(Object? o) => o is HealthRecord;
}
