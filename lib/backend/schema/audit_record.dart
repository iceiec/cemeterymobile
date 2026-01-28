import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class AuditRecord extends FirestoreRecord {
  AuditRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "id" field.
  DocumentReference? _id;
  DocumentReference? get id => _id;
  bool hasId() => _id != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "action" field.
  String? _action;
  String get action => _action ?? '';
  bool hasAction() => _action != null;

  // "timestamp" field.
  DateTime? _timestamp;
  DateTime? get timestamp => _timestamp;
  bool hasTimestamp() => _timestamp != null;

  // "ipAddress" field.
  String? _ipAddress;
  String get ipAddress => _ipAddress ?? '';
  bool hasIpAddress() => _ipAddress != null;

  // "userEmail" field.
  String? _userEmail;
  String get userEmail => _userEmail ?? '';
  bool hasUserEmail() => _userEmail != null;

  // "userId" field.
  String? _userId;
  String get userId => _userId ?? '';
  bool hasUserId() => _userId != null;

  // "userType" field.
  String? _userType;
  String get userType => _userType ?? '';
  bool hasUserType() => _userType != null;

  // "details" field.
  String? _details;
  String get details => _details ?? '';
  bool hasDetails() => _details != null;

  // "deviceInfo" field.
  String? _deviceInfo;
  String get deviceInfo => _deviceInfo ?? '';
  bool hasDeviceInfo() => _deviceInfo != null;

  // "publicIp" field.
  String? _publicIp;
  String get publicIp => _publicIp ?? '';
  bool hasPublicIp() => _publicIp != null;

  // "localIp" field.
  String? _localIp;
  String get localIp => _localIp ?? '';
  bool hasLocalIp() => _localIp != null;

  // "ipLocation" field.
  String? _ipLocation;
  String get ipLocation => _ipLocation ?? '';
  bool hasIpLocation() => _ipLocation != null;

  void _initializeFields() {
    _id = snapshotData['id'] as DocumentReference?;
    _name = snapshotData['name'] as String?;
    _action = snapshotData['action'] as String?;
    _timestamp = snapshotData['timestamp'] as DateTime?;
    _ipAddress = snapshotData['ipAddress'] as String?;
    _userEmail = snapshotData['userEmail'] as String?;
    _userId = snapshotData['userId'] as String?;
    _userType = snapshotData['userType'] as String?;
    _details = snapshotData['details'] as String?;
    _deviceInfo = snapshotData['deviceInfo'] as String?;
    _publicIp = snapshotData['publicIp'] as String?;
    _localIp = snapshotData['localIp'] as String?;
    _ipLocation = snapshotData['ipLocation'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('audit');

  static Stream<AuditRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => AuditRecord.fromSnapshot(s));

  static Future<AuditRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => AuditRecord.fromSnapshot(s));

  static AuditRecord fromSnapshot(DocumentSnapshot snapshot) => AuditRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static AuditRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      AuditRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'AuditRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is AuditRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createAuditRecordData({
  DocumentReference? id,
  String? name,
  String? action,
  DateTime? timestamp,
  String? ipAddress,
  String? userEmail,
  String? userId,
  String? userType,
  String? details,
  String? deviceInfo,
  String? publicIp,
  String? localIp,
  String? ipLocation,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'id': id,
      'name': name,
      'action': action,
      'timestamp': timestamp,
      'ipAddress': ipAddress,
      'userEmail': userEmail,
      'userId': userId,
      'userType': userType,
      'details': details,
      'deviceInfo': deviceInfo,
      'publicIp': publicIp,
      'localIp': localIp,
      'ipLocation': ipLocation,
    }.withoutNulls,
  );

  return firestoreData;
}

class AuditRecordDocumentEquality implements Equality<AuditRecord> {
  const AuditRecordDocumentEquality();

  @override
  bool equals(AuditRecord? e1, AuditRecord? e2) {
    return e1?.id == e2?.id &&
        e1?.name == e2?.name &&
        e1?.action == e2?.action &&
        e1?.timestamp == e2?.timestamp &&
        e1?.ipAddress == e2?.ipAddress &&
        e1?.userEmail == e2?.userEmail &&
        e1?.userId == e2?.userId &&
        e1?.userType == e2?.userType &&
        e1?.details == e2?.details &&
        e1?.deviceInfo == e2?.deviceInfo;
  }

  @override
  int hash(AuditRecord? e) =>
      const ListEquality().hash([
        e?.id, 
        e?.name, 
        e?.action, 
        e?.timestamp, 
        e?.ipAddress, 
        e?.userEmail, 
        e?.userId, 
        e?.userType, 
        e?.details, 
        e?.deviceInfo
      ]);

  @override
  bool isValidKey(Object? o) => o is AuditRecord;
}
