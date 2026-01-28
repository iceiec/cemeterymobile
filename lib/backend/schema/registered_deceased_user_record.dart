import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class RegisteredDeceasedUserRecord extends FirestoreRecord {
  RegisteredDeceasedUserRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "userID" field.
  String? _userID;
  String get userID => _userID ?? '';
  bool hasUserID() => _userID != null;

  // "contractID" field.
  int? _contractID;
  int get contractID => _contractID ?? 0;
  bool hasContractID() => _contractID != null;

  // "registeredDeceased" field.
  String? _registeredDeceased;
  String get registeredDeceased => _registeredDeceased ?? '';
  bool hasRegisteredDeceased() => _registeredDeceased != null;

  // "applicants" field.
  String? _applicants;
  String get applicants => _applicants ?? '';
  bool hasApplicants() => _applicants != null;

  // "regisFullName" field.
  List<String>? _regisFullName;
  List<String> get regisFullName => _regisFullName ?? const [];
  bool hasRegisFullName() => _regisFullName != null;

  // "regisEmail" field.
  List<String>? _regisEmail;
  List<String> get regisEmail => _regisEmail ?? const [];
  bool hasRegisEmail() => _regisEmail != null;

  // "documentID" field.
  String? _documentID;
  String get documentID => _documentID ?? '';
  bool hasDocumentID() => _documentID != null;

  // "deceasedDateOfExpiration" field.
  DateTime? _deceasedDateOfExpiration;
  DateTime? get deceasedDateOfExpiration => _deceasedDateOfExpiration;
  bool hasDeceasedDateOfExpiration() => _deceasedDateOfExpiration != null;

  // "deceasedDateOfDeath" field.
  DateTime? _deceasedDateOfDeath;
  DateTime? get deceasedDateOfDeath => _deceasedDateOfDeath;
  bool hasDeceasedDateOfDeath() => _deceasedDateOfDeath != null;

  // "beneficiaryPermissions" field.
  List<String>? _beneficiaryPermissions;
  List<String> get beneficiaryPermissions => _beneficiaryPermissions ?? const [];
  bool hasBeneficiaryPermissions() => _beneficiaryPermissions != null;

  // "lastPaymentDate" field.
  DateTime? _lastPaymentDate;
  DateTime? get lastPaymentDate => _lastPaymentDate;
  bool hasLastPaymentDate() => _lastPaymentDate != null;

  // "paymentHistory" field.
  List<String>? _paymentHistory;
  List<String> get paymentHistory => _paymentHistory ?? const [];
  bool hasPaymentHistory() => _paymentHistory != null;

  void _initializeFields() {
    _userID = snapshotData['userID'] as String?;
    _contractID = castToType<int>(snapshotData['contractID']);
    _registeredDeceased = snapshotData['registeredDeceased'] as String?;
    _applicants = snapshotData['applicants'] as String?;
    _regisFullName = getDataList(snapshotData['regisFullName']);
    _regisEmail = getDataList(snapshotData['regisEmail']);
    _documentID = snapshotData['documentID'] as String?;
    _deceasedDateOfExpiration =
        snapshotData['deceasedDateOfExpiration'] as DateTime?;
    _deceasedDateOfDeath = snapshotData['deceasedDateOfDeath'] as DateTime?;
    _beneficiaryPermissions = getDataList(snapshotData['beneficiaryPermissions']);
    _lastPaymentDate = snapshotData['lastPaymentDate'] as DateTime?;
    _paymentHistory = getDataList(snapshotData['paymentHistory']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('registeredDeceasedUser');

  static Stream<RegisteredDeceasedUserRecord> getDocument(
          DocumentReference ref) =>
      ref.snapshots().map((s) => RegisteredDeceasedUserRecord.fromSnapshot(s));

  static Future<RegisteredDeceasedUserRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => RegisteredDeceasedUserRecord.fromSnapshot(s));

  static RegisteredDeceasedUserRecord fromSnapshot(DocumentSnapshot snapshot) =>
      RegisteredDeceasedUserRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static RegisteredDeceasedUserRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      RegisteredDeceasedUserRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'RegisteredDeceasedUserRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is RegisteredDeceasedUserRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createRegisteredDeceasedUserRecordData({
  String? userID,
  int? contractID,
  String? registeredDeceased,
  String? applicants,
  String? documentID,
  DateTime? deceasedDateOfExpiration,
  DateTime? deceasedDateOfDeath,
  List<String>? beneficiaryPermissions,
  DateTime? lastPaymentDate,
  List<String>? paymentHistory,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'userID': userID,
      'contractID': contractID,
      'registeredDeceased': registeredDeceased,
      'applicants': applicants,
      'documentID': documentID,
      'deceasedDateOfExpiration': deceasedDateOfExpiration,
      'deceasedDateOfDeath': deceasedDateOfDeath,
      'beneficiaryPermissions': beneficiaryPermissions,
      'lastPaymentDate': lastPaymentDate,
      'paymentHistory': paymentHistory,
    }.withoutNulls,
  );

  return firestoreData;
}

class RegisteredDeceasedUserRecordDocumentEquality
    implements Equality<RegisteredDeceasedUserRecord> {
  const RegisteredDeceasedUserRecordDocumentEquality();

  @override
  bool equals(
      RegisteredDeceasedUserRecord? e1, RegisteredDeceasedUserRecord? e2) {
    const listEquality = ListEquality();
    return e1?.userID == e2?.userID &&
        e1?.contractID == e2?.contractID &&
        e1?.registeredDeceased == e2?.registeredDeceased &&
        e1?.applicants == e2?.applicants &&
        listEquality.equals(e1?.regisFullName, e2?.regisFullName) &&
        listEquality.equals(e1?.regisEmail, e2?.regisEmail) &&
        e1?.documentID == e2?.documentID &&
        e1?.deceasedDateOfExpiration == e2?.deceasedDateOfExpiration &&
        e1?.deceasedDateOfDeath == e2?.deceasedDateOfDeath &&
        listEquality.equals(e1?.beneficiaryPermissions, e2?.beneficiaryPermissions) &&
        e1?.lastPaymentDate == e2?.lastPaymentDate &&
        listEquality.equals(e1?.paymentHistory, e2?.paymentHistory);
  }

  @override
  int hash(RegisteredDeceasedUserRecord? e) => const ListEquality().hash([
        e?.userID,
        e?.contractID,
        e?.registeredDeceased,
        e?.applicants,
        e?.regisFullName,
        e?.regisEmail,
        e?.documentID,
        e?.deceasedDateOfExpiration,
        e?.deceasedDateOfDeath,
        e?.beneficiaryPermissions,
        e?.lastPaymentDate,
        e?.paymentHistory
      ]);

  @override
  bool isValidKey(Object? o) => o is RegisteredDeceasedUserRecord;
}
