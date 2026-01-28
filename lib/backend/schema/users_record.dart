import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Accounts
class UsersRecord extends FirestoreRecord {
  UsersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "fullname" field.
  String? _fullname;
  String get fullname => _fullname ?? '';
  bool hasFullname() => _fullname != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "password" field.
  String? _password;
  String get password => _password ?? '';
  bool hasPassword() => _password != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "type" field.
  String? _type;
  String get type => _type ?? '';
  bool hasType() => _type != null;

  // "dateofbirth" field.
  DateTime? _dateofbirth;
  DateTime? get dateofbirth => _dateofbirth;
  bool hasDateofbirth() => _dateofbirth != null;

  // "registeredUserLevel" field.
  String? _registeredUserLevel;
  String get registeredUserLevel => _registeredUserLevel ?? '';
  bool hasRegisteredUserLevel() => _registeredUserLevel != null;

  // "registeredUser" field.
  List<String>? _registeredUser;
  List<String> get registeredUser => _registeredUser ?? const [];
  bool hasRegisteredUser() => _registeredUser != null;

  // "registeredDeceasedID" field.
  List<int>? _registeredDeceasedID;
  List<int> get registeredDeceasedID => _registeredDeceasedID ?? const [];
  bool hasRegisteredDeceasedID() => _registeredDeceasedID != null;

  // "notifTrue" field.
  bool? _notifTrue;
  bool get notifTrue => _notifTrue ?? true;
  bool hasNotifTrue() => _notifTrue != null;

  // "notification" field.
  String? _notification;
  String get notification => _notification ?? '';
  bool hasNotification() => _notification != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _fullname = snapshotData['fullname'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _password = snapshotData['password'] as String?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _uid = snapshotData['uid'] as String?;
    _type = snapshotData['type'] as String?;
    _dateofbirth = snapshotData['dateofbirth'] as DateTime?;
    _registeredUserLevel = snapshotData['registeredUserLevel'] as String?;
    _registeredUser = getDataList(snapshotData['registeredUser']);
    _registeredDeceasedID = getDataList(snapshotData['registeredDeceasedID']);
    _notifTrue = snapshotData['notifTrue'] as bool?;
    _notification = snapshotData['notification'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('users');

  static Stream<UsersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UsersRecord.fromSnapshot(s));

  static Future<UsersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UsersRecord.fromSnapshot(s));

  static UsersRecord fromSnapshot(DocumentSnapshot snapshot) => UsersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UsersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UsersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UsersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UsersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUsersRecordData({
  String? email,
  String? fullname,
  String? displayName,
  String? photoUrl,
  String? password,
  String? phoneNumber,
  DateTime? createdTime,
  String? uid,
  String? type,
  DateTime? dateofbirth,
  String? registeredUserLevel,
  bool? notifTrue,
  String? notification,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'fullname': fullname,
      'display_name': displayName,
      'photo_url': photoUrl,
      'password': password,
      'phone_number': phoneNumber,
      'created_time': createdTime,
      'uid': uid,
      'type': type,
      'dateofbirth': dateofbirth,
      'registeredUserLevel': registeredUserLevel,
      'notifTrue': notifTrue,
      'notification': notification,
    }.withoutNulls,
  );

  return firestoreData;
}

class UsersRecordDocumentEquality implements Equality<UsersRecord> {
  const UsersRecordDocumentEquality();

  @override
  bool equals(UsersRecord? e1, UsersRecord? e2) {
    const listEquality = ListEquality();
    return e1?.email == e2?.email &&
        e1?.fullname == e2?.fullname &&
        e1?.displayName == e2?.displayName &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.password == e2?.password &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.createdTime == e2?.createdTime &&
        e1?.uid == e2?.uid &&
        e1?.type == e2?.type &&
        e1?.dateofbirth == e2?.dateofbirth &&
        e1?.registeredUserLevel == e2?.registeredUserLevel &&
        listEquality.equals(e1?.registeredUser, e2?.registeredUser) &&
        listEquality.equals(e1?.registeredDeceasedID, e2?.registeredDeceasedID);
  }

  @override
  int hash(UsersRecord? e) => const ListEquality().hash([
        e?.email,
        e?.fullname,
        e?.displayName,
        e?.photoUrl,
        e?.password,
        e?.phoneNumber,
        e?.createdTime,
        e?.uid,
        e?.type,
        e?.dateofbirth,
        e?.registeredUserLevel,
        e?.registeredUser,
        e?.registeredDeceasedID
      ]);

  @override
  bool isValidKey(Object? o) => o is UsersRecord;
}
