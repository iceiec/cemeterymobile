import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class VisitorlogRecord extends FirestoreRecord {
  VisitorlogRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "timestamp" field.
  DateTime? _timestamp;
  DateTime? get timestamp => _timestamp;
  bool hasTimestamp() => _timestamp != null;

  // "visitorid" field.
  String? _visitorid;
  String get visitorid => _visitorid ?? '';
  bool hasVisitorid() => _visitorid != null;

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "address" field.
  String? _address;
  String get address => _address ?? '';
  bool hasAddress() => _address != null;

  void _initializeFields() {
    _name = snapshotData['name'] as String?;
    _timestamp = snapshotData['timestamp'] as DateTime?;
    _visitorid = snapshotData['visitorid'] as String?;
    _email = snapshotData['email'] as String?;
    _address = snapshotData['address'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('visitorlog');

  static Stream<VisitorlogRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => VisitorlogRecord.fromSnapshot(s));

  static Future<VisitorlogRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => VisitorlogRecord.fromSnapshot(s));

  static VisitorlogRecord fromSnapshot(DocumentSnapshot snapshot) =>
      VisitorlogRecord._(
        snapshot.reference,
        snapshot.data() as Map<String, dynamic>,
      );

  static VisitorlogRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      VisitorlogRecord._(reference, data);

  @override
  String toString() =>
      'VisitorlogRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is VisitorlogRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createVisitorlogRecordData({
  String? name,
  DateTime? timestamp,
  String? visitorid,
  String? email,
  String? address,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'name': name,
      'timestamp': timestamp,
      'visitorid': visitorid,
      'email': email,
      'address': address,
    }.withoutNulls,
  );

  return firestoreData;
}

class VisitorlogRecordDocumentEquality
    implements Equality<VisitorlogRecord> {
  const VisitorlogRecordDocumentEquality();

  @override
  bool equals(VisitorlogRecord? e1, VisitorlogRecord? e2) {
    return e1?.name == e2?.name &&
        e1?.timestamp == e2?.timestamp &&
        e1?.visitorid == e2?.visitorid &&
        e1?.email == e2?.email &&
        e1?.address == e2?.address;
  }

  @override
  int hash(VisitorlogRecord? e) =>
      const ListEquality().hash([e?.name, e?.timestamp, e?.visitorid, e?.email, e?.address]);

  @override
  bool isValidKey(Object? o) => o is VisitorlogRecord;
}
