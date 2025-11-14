import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UserRecord extends FirestoreRecord {
  UserRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "us_fname" field.
  String? _usFname;
  String get usFname => _usFname ?? '';
  bool hasUsFname() => _usFname != null;

  // "us_lname" field.
  String? _usLname;
  String get usLname => _usLname ?? '';
  bool hasUsLname() => _usLname != null;

  // "us_birthdate" field.
  DateTime? _usBirthdate;
  DateTime? get usBirthdate => _usBirthdate;
  bool hasUsBirthdate() => _usBirthdate != null;

  // "us_weight" field.
  String? _usWeight;
  String get usWeight => _usWeight ?? '';
  bool hasUsWeight() => _usWeight != null;

  // "us_height" field.
  String? _usHeight;
  String get usHeight => _usHeight ?? '';
  bool hasUsHeight() => _usHeight != null;

  // "us_bloodtype" field.
  String? _usBloodtype;
  String get usBloodtype => _usBloodtype ?? '';
  bool hasUsBloodtype() => _usBloodtype != null;

  // "us_type" field.
  String? _usType;
  String get usType => _usType ?? '';
  bool hasUsType() => _usType != null;

  // "us_sex" field.
  String? _usSex;
  String get usSex => _usSex ?? '';
  bool hasUsSex() => _usSex != null;

  // "us_street" field.
  String? _usStreet;
  String get usStreet => _usStreet ?? '';
  bool hasUsStreet() => _usStreet != null;

  // "us_barangay" field.
  String? _usBarangay;
  String get usBarangay => _usBarangay ?? '';
  bool hasUsBarangay() => _usBarangay != null;

  // "us_city" field.
  String? _usCity;
  String get usCity => _usCity ?? '';
  bool hasUsCity() => _usCity != null;

  // "us_province" field.
  String? _usProvince;
  String get usProvince => _usProvince ?? '';
  bool hasUsProvince() => _usProvince != null;

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  void _initializeFields() {
    _usFname = snapshotData['us_fname'] as String?;
    _usLname = snapshotData['us_lname'] as String?;
    _usBirthdate = snapshotData['us_birthdate'] as DateTime?;
    _usWeight = snapshotData['us_weight'] as String?;
    _usHeight = snapshotData['us_height'] as String?;
    _usBloodtype = snapshotData['us_bloodtype'] as String?;
    _usType = snapshotData['us_type'] as String?;
    _usSex = snapshotData['us_sex'] as String?;
    _usStreet = snapshotData['us_street'] as String?;
    _usBarangay = snapshotData['us_barangay'] as String?;
    _usCity = snapshotData['us_city'] as String?;
    _usProvince = snapshotData['us_province'] as String?;
    _email = snapshotData['email'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _uid = snapshotData['uid'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _phoneNumber = snapshotData['phone_number'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('user');

  static Stream<UserRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UserRecord.fromSnapshot(s));

  static Future<UserRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UserRecord.fromSnapshot(s));

  static UserRecord fromSnapshot(DocumentSnapshot snapshot) => UserRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UserRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UserRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UserRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UserRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUserRecordData({
  String? usFname,
  String? usLname,
  DateTime? usBirthdate,
  String? usWeight,
  String? usHeight,
  String? usBloodtype,
  String? usType,
  String? usSex,
  String? usStreet,
  String? usBarangay,
  String? usCity,
  String? usProvince,
  String? email,
  String? displayName,
  String? photoUrl,
  String? uid,
  DateTime? createdTime,
  String? phoneNumber,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'us_fname': usFname,
      'us_lname': usLname,
      'us_birthdate': usBirthdate,
      'us_weight': usWeight,
      'us_height': usHeight,
      'us_bloodtype': usBloodtype,
      'us_type': usType,
      'us_sex': usSex,
      'us_street': usStreet,
      'us_barangay': usBarangay,
      'us_city': usCity,
      'us_province': usProvince,
      'email': email,
      'display_name': displayName,
      'photo_url': photoUrl,
      'uid': uid,
      'created_time': createdTime,
      'phone_number': phoneNumber,
    }.withoutNulls,
  );

  return firestoreData;
}

class UserRecordDocumentEquality implements Equality<UserRecord> {
  const UserRecordDocumentEquality();

  @override
  bool equals(UserRecord? e1, UserRecord? e2) {
    return e1?.usFname == e2?.usFname &&
        e1?.usLname == e2?.usLname &&
        e1?.usBirthdate == e2?.usBirthdate &&
        e1?.usWeight == e2?.usWeight &&
        e1?.usHeight == e2?.usHeight &&
        e1?.usBloodtype == e2?.usBloodtype &&
        e1?.usType == e2?.usType &&
        e1?.usSex == e2?.usSex &&
        e1?.usStreet == e2?.usStreet &&
        e1?.usBarangay == e2?.usBarangay &&
        e1?.usCity == e2?.usCity &&
        e1?.usProvince == e2?.usProvince &&
        e1?.email == e2?.email &&
        e1?.displayName == e2?.displayName &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.uid == e2?.uid &&
        e1?.createdTime == e2?.createdTime &&
        e1?.phoneNumber == e2?.phoneNumber;
  }

  @override
  int hash(UserRecord? e) => const ListEquality().hash([
        e?.usFname,
        e?.usLname,
        e?.usBirthdate,
        e?.usWeight,
        e?.usHeight,
        e?.usBloodtype,
        e?.usType,
        e?.usSex,
        e?.usStreet,
        e?.usBarangay,
        e?.usCity,
        e?.usProvince,
        e?.email,
        e?.displayName,
        e?.photoUrl,
        e?.uid,
        e?.createdTime,
        e?.phoneNumber
      ]);

  @override
  bool isValidKey(Object? o) => o is UserRecord;
}
