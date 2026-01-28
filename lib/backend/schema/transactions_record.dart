import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// transactions
class TransactionsRecord extends FirestoreRecord {
  TransactionsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "uID" field.
  String? _uID;
  String get uID => _uID ?? '';
  bool hasUID() => _uID != null;

  // "transaction_date" field.
  DateTime? _transactionDate;
  DateTime? get transactionDate => _transactionDate;
  bool hasTransactionDate() => _transactionDate != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "street" field.
  String? _street;
  String get street => _street ?? '';
  bool hasStreet() => _street != null;

  // "loc" field.
  String? _loc;
  String get loc => _loc ?? '';
  bool hasLoc() => _loc != null;

  // "payment_method" field.
  String? _paymentMethod;
  String get paymentMethod => _paymentMethod ?? '';
  bool hasPaymentMethod() => _paymentMethod != null;

  // "contract_id" field.
  String? _contractId;
  String get contractId => _contractId ?? '';
  bool hasContractId() => _contractId != null;

  // "tid" field.
  String? _tid;
  String get tid => _tid ?? '';
  bool hasTid() => _tid != null;

  // "type" field.
  String? _type;
  String get type => _type ?? '';
  bool hasType() => _type != null;

  // "isClicked" field.
  bool? _isClicked;
  bool get isClicked => _isClicked ?? false;
  bool hasIsClicked() => _isClicked != null;

  // "address" field.
  String? _address;
  String get address => _address ?? '';
  bool hasAddress() => _address != null;

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "paymentno" field.
  int? _paymentno;
  int get paymentno => _paymentno ?? 0;
  bool hasPaymentno() => _paymentno != null;

  // "amount" field.
  int? _amount;
  int get amount => _amount ?? 0;
  bool hasAmount() => _amount != null;

  // "loctype" field.
  String? _loctype;
  String get loctype => _loctype ?? '';
  bool hasLoctype() => _loctype != null;

  // "tId" field.
  String? _tId;
  String get tId => _tId ?? '';
  bool hasTId() => _tId != null;

  // "rem_balance" field.
  String? _remBalance;
  String get remBalance => _remBalance ?? '';
  bool hasRemBalance() => _remBalance != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "paymenttype" field.
  String? _paymenttype;
  String get paymenttype => _paymenttype ?? '';
  bool hasPaymenttype() => _paymenttype != null;

  // "balance_before_payment" field.
  int? _balanceBeforePayment;
  int get balanceBeforePayment => _balanceBeforePayment ?? 0;
  bool hasBalanceBeforePayment() => _balanceBeforePayment != null;

  // "balance_after_payment" field.
  int? _balanceAfterPayment;
  int get balanceAfterPayment => _balanceAfterPayment ?? 0;
  bool hasBalanceAfterPayment() => _balanceAfterPayment != null;

  // "isHidden" field.
  bool? _isHidden;
  bool get isHidden => _isHidden ?? false;
  bool hasIsHidden() => _isHidden != null;

  // "deceased" field.
  String? _deceased;
  String get deceased => _deceased ?? '';
  bool hasDeceased() => _deceased != null;

  // "applicant" field.
  String? _applicant;
  String get applicant => _applicant ?? '';
  bool hasApplicant() => _applicant != null;

  // "new_expiration_date" field.
  DateTime? _newExpirationDate;
  DateTime? get newExpirationDate => _newExpirationDate;
  bool hasNewExpirationDate() => _newExpirationDate != null;

  void _initializeFields() {
    _uID = snapshotData['uID'] as String?;
    _transactionDate = snapshotData['transaction_date'] as DateTime?;
    _status = snapshotData['status'] as String?;
    _street = snapshotData['street'] as String?;
    _loc = snapshotData['loc'] as String?;
    _paymentMethod = snapshotData['payment_method'] as String?;
    _contractId = snapshotData['contract_id'] as String?;
    _tid = snapshotData['tid'] as String?;
    _type = snapshotData['type'] as String?;
    _isClicked = snapshotData['isClicked'] as bool?;
    _address = snapshotData['address'] as String?;
    _email = snapshotData['email'] as String?;
    _paymentno = castToType<int>(snapshotData['paymentno']);
    _amount = castToType<int>(snapshotData['amount']);
    _loctype = snapshotData['loctype'] as String?;
    _tId = snapshotData['tId'] as String?;
    _remBalance = snapshotData['rem_balance'] as String?;
    _name = snapshotData['name'] as String?;
    _paymenttype = snapshotData['paymenttype'] as String?;
    _balanceBeforePayment = castToType<int>(snapshotData['balance_before_payment']);
    _balanceAfterPayment = castToType<int>(snapshotData['balance_after_payment']);
    _isHidden = snapshotData['isHidden'] as bool?;
    _deceased = snapshotData['deceased'] as String?;
    _applicant = snapshotData['applicant'] as String?;
    _newExpirationDate = snapshotData['new_expiration_date'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('transactions');

  static Stream<TransactionsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => TransactionsRecord.fromSnapshot(s));

  static Future<TransactionsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => TransactionsRecord.fromSnapshot(s));

  static TransactionsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      TransactionsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static TransactionsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      TransactionsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'TransactionsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is TransactionsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createTransactionsRecordData({
  String? uID,
  DateTime? transactionDate,
  String? status,
  String? street,
  String? loc,
  String? paymentMethod,
  String? contractId,
  String? tid,
  String? type,
  bool? isClicked,
  String? address,
  String? email,
  int? paymentno,
  int? amount,
  String? loctype,
  String? tId,
  String? remBalance,
  String? name,
  String? paymenttype,
  int? balanceBeforePayment,
  int? balanceAfterPayment,
  bool? isHidden,
  String? deceased,
  String? applicant,
  DateTime? newExpirationDate,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'uID': uID,
      'transaction_date': transactionDate,
      'status': status,
      'street': street,
      'loc': loc,
      'payment_method': paymentMethod,
      'contract_id': contractId,
      'tid': tid,
      'type': type,
      'isClicked': isClicked,
      'address': address,
      'email': email,
      'paymentno': paymentno,
      'amount': amount,
      'loctype': loctype,
      'tId': tId,
      'rem_balance': remBalance,
      'name': name,
      'paymenttype': paymenttype,
      'balance_before_payment': balanceBeforePayment,
      'balance_after_payment': balanceAfterPayment,
      'isHidden': isHidden,
      'deceased': deceased,
      'applicant': applicant,
      'new_expiration_date': newExpirationDate,
    }.withoutNulls,
  );

  return firestoreData;
}

class TransactionsRecordDocumentEquality
    implements Equality<TransactionsRecord> {
  const TransactionsRecordDocumentEquality();

  @override
  bool equals(TransactionsRecord? e1, TransactionsRecord? e2) {
    return e1?.uID == e2?.uID &&
        e1?.transactionDate == e2?.transactionDate &&
        e1?.status == e2?.status &&
        e1?.street == e2?.street &&
        e1?.loc == e2?.loc &&
        e1?.paymentMethod == e2?.paymentMethod &&
        e1?.tid == e2?.tid &&
        e1?.type == e2?.type &&
        e1?.isClicked == e2?.isClicked &&
        e1?.address == e2?.address &&
        e1?.email == e2?.email &&
        e1?.paymentno == e2?.paymentno &&
        e1?.amount == e2?.amount &&
        e1?.loctype == e2?.loctype &&
        e1?.tId == e2?.tId &&
        e1?.remBalance == e2?.remBalance &&
        e1?.name == e2?.name &&
        e1?.paymenttype == e2?.paymenttype &&
        e1?.balanceBeforePayment == e2?.balanceBeforePayment &&
        e1?.balanceAfterPayment == e2?.balanceAfterPayment &&
        e1?.isHidden == e2?.isHidden &&
        e1?.deceased == e2?.deceased;
  }

  @override
  int hash(TransactionsRecord? e) => const ListEquality().hash([
        e?.uID,
        e?.transactionDate,
        e?.status,
        e?.street,
        e?.loc,
        e?.paymentMethod,
        e?.contractId,
        e?.tid,
        e?.type,
        e?.isClicked,
        e?.address,
        e?.email,
        e?.paymentno,
        e?.amount,
        e?.loctype,
        e?.tId,
        e?.remBalance,
        e?.name,
        e?.paymenttype,
        e?.balanceBeforePayment,
        e?.balanceAfterPayment,
        e?.isHidden,
        e?.deceased
      ]);

  @override
  bool isValidKey(Object? o) => o is TransactionsRecord;
}
