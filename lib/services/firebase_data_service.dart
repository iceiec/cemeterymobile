import 'package:cloud_firestore/cloud_firestore.dart';
import '../backend/backend.dart';

class FirebaseDataService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Get all available collections and their basic info
  static Future<Map<String, dynamic>> getCollectionsOverview() async {
    try {
      final collections = <String, dynamic>{};
      
      // Get counts for each collection
      collections['users'] = await _getCollectionCount('users');
      collections['contract'] = await _getCollectionCount('contract');
      collections['transactions'] = await _getCollectionCount('transactions');
      collections['registeredDeceasedUser'] = await _getCollectionCount('registeredDeceasedUser');
      collections['registeredBeneficiaries'] = await _getCollectionCount('registeredBeneficiaries');
      collections['images'] = await _getCollectionCount('images');
      collections['audit'] = await _getCollectionCount('audit');
      
      return collections;
    } catch (e) {
      return {'error': 'Failed to get collections overview: ${e.toString()}'};
    }
  }

  // Search for deceased records by name
  static Future<List<Map<String, dynamic>>> searchDeceasedByName(String name) async {
    try {
      final query = _firestore
          .collection('registeredDeceasedUser')
          .where('registeredDeceased', isGreaterThanOrEqualTo: name)
          .where('registeredDeceased', isLessThan: name + 'z')
          .limit(20);
      
      final snapshot = await query.get();
      return snapshot.docs.map((doc) => {
        'id': doc.id,
        'registeredDeceased': doc.data()['registeredDeceased'] ?? '',
        'contractID': doc.data()['contractID'] ?? '',
        'applicants': doc.data()['applicants'] ?? '',
        'deceasedDateOfDeath': doc.data()['deceasedDateOfDeath']?.toDate()?.toString() ?? '',
        'deceasedDateOfExpiration': doc.data()['deceasedDateOfExpiration']?.toDate()?.toString() ?? '',
        'regisFullName': doc.data()['regisFullName'] ?? [],
        'regisEmail': doc.data()['regisEmail'] ?? [],
      }).toList();
    } catch (e) {
      return [];
    }
  }

  // Get user information
  static Future<List<Map<String, dynamic>>> getUsers() async {
    try {
      final query = _firestore.collection('users').limit(50);
      final snapshot = await query.get();
      return snapshot.docs.map((doc) => {
        'id': doc.id,
        'email': doc.data()['email'] ?? '',
        'fullname': doc.data()['fullname'] ?? '',
        'displayName': doc.data()['display_name'] ?? '',
        'phoneNumber': doc.data()['phone_number'] ?? '',
        'type': doc.data()['type'] ?? '',
        'createdTime': doc.data()['created_time']?.toDate()?.toString() ?? '',
        'registeredUserLevel': doc.data()['registeredUserLevel'] ?? '',
      }).toList();
    } catch (e) {
      return [];
    }
  }

  // Get contract information
  static Future<List<Map<String, dynamic>>> getContracts() async {
    try {
      final query = _firestore.collection('contract').limit(50);
      final snapshot = await query.get();
      return snapshot.docs.map((doc) => {
        'id': doc.id,
        'contractID': doc.data()['contractID'] ?? '',
        'deceasedName': doc.data()['deceasedName'] ?? '',
        'applicantName': doc.data()['applicantName'] ?? '',
        'contractType': doc.data()['contractType'] ?? '',
        'location': doc.data()['location'] ?? '',
        'expirationDate': doc.data()['expirationDate']?.toDate()?.toString() ?? '',
        'status': doc.data()['status'] ?? '',
      }).toList();
    } catch (e) {
      return [];
    }
  }

  // Get recent transactions
  static Future<List<Map<String, dynamic>>> getRecentTransactions({int limit = 20}) async {
    try {
      final query = _firestore
          .collection('transactions')
          .orderBy('transaction_date', descending: true)
          .limit(limit);
      
      final snapshot = await query.get();
      return snapshot.docs.map((doc) => {
        'id': doc.id,
        'amount': doc.data()['amount'] ?? 0,
        'transactionDate': doc.data()['transaction_date']?.toDate()?.toString() ?? '',
        'status': doc.data()['status'] ?? '',
        'paymentMethod': doc.data()['paymentMethod'] ?? '',
        'contractID': doc.data()['contractID'] ?? '',
        'uID': doc.data()['uID'] ?? '',
      }).toList();
    } catch (e) {
      return [];
    }
  }

  // Get beneficiary information
  static Future<List<Map<String, dynamic>>> getBeneficiaries() async {
    try {
      final query = _firestore.collection('registeredBeneficiaries').limit(50);
      final snapshot = await query.get();
      return snapshot.docs.map((doc) => {
        'id': doc.id,
        'contractID': doc.data()['contractID'] ?? '',
        'beneficiaryName': doc.data()['beneficiaryName'] ?? '',
        'beneficiaryEmail': doc.data()['beneficiaryEmail'] ?? '',
        'relationship': doc.data()['relationship'] ?? '',
        'permissions': doc.data()['permissions'] ?? [],
        'addedDate': doc.data()['addedDate']?.toDate()?.toString() ?? '',
      }).toList();
    } catch (e) {
      return [];
    }
  }

  // Get images information
  static Future<List<Map<String, dynamic>>> getImages() async {
    try {
      final query = _firestore.collection('images').limit(50);
      final snapshot = await query.get();
      return snapshot.docs.map((doc) => {
        'id': doc.id,
        'imageUrl': doc.data()['imageUrl'] ?? '',
        'imageName': doc.data()['imageName'] ?? '',
        'section': doc.data()['section'] ?? '',
        'street': doc.data()['street'] ?? '',
        'uploadDate': doc.data()['uploadDate']?.toDate()?.toString() ?? '',
        'description': doc.data()['description'] ?? '',
      }).toList();
    } catch (e) {
      return [];
    }
  }

  // Get audit logs
  static Future<List<Map<String, dynamic>>> getAuditLogs({int limit = 20}) async {
    try {
      final query = _firestore
          .collection('audit')
          .orderBy('timestamp', descending: true)
          .limit(limit);
      
      final snapshot = await query.get();
      return snapshot.docs.map((doc) => {
        'id': doc.id,
        'action': doc.data()['action'] ?? '',
        'userId': doc.data()['userId'] ?? '',
        'timestamp': doc.data()['timestamp']?.toDate()?.toString() ?? '',
        'details': doc.data()['details'] ?? '',
        'ipAddress': doc.data()['ipAddress'] ?? '',
      }).toList();
    } catch (e) {
      return [];
    }
  }

  // Get collection count
  static Future<int> _getCollectionCount(String collectionName) async {
    try {
      final snapshot = await _firestore.collection(collectionName).get();
      return snapshot.docs.length;
    } catch (e) {
      return 0;
    }
  }

  // Get specific deceased record by ID
  static Future<Map<String, dynamic>?> getDeceasedRecordById(String id) async {
    try {
      final doc = await _firestore.collection('registeredDeceasedUser').doc(id).get();
      if (doc.exists) {
        final data = doc.data()!;
        return {
          'id': doc.id,
          'registeredDeceased': data['registeredDeceased'] ?? '',
          'contractID': data['contractID'] ?? '',
          'applicants': data['applicants'] ?? '',
          'deceasedDateOfDeath': data['deceasedDateOfDeath']?.toDate()?.toString() ?? '',
          'deceasedDateOfExpiration': data['deceasedDateOfExpiration']?.toDate()?.toString() ?? '',
          'regisFullName': data['regisFullName'] ?? [],
          'regisEmail': data['regisEmail'] ?? [],
          'beneficiaryPermissions': data['beneficiaryPermissions'] ?? [],
          'lastPaymentDate': data['lastPaymentDate']?.toDate()?.toString() ?? '',
          'paymentHistory': data['paymentHistory'] ?? [],
        };
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  // Get contract by ID
  static Future<Map<String, dynamic>?> getContractById(String id) async {
    try {
      final doc = await _firestore.collection('contract').doc(id).get();
      if (doc.exists) {
        final data = doc.data()!;
        return {
          'id': doc.id,
          'contractID': data['contractID'] ?? '',
          'deceasedName': data['deceasedName'] ?? '',
          'applicantName': data['applicantName'] ?? '',
          'contractType': data['contractType'] ?? '',
          'location': data['location'] ?? '',
          'section': data['section'] ?? '',
          'expirationDate': data['expirationDate']?.toDate()?.toString() ?? '',
          'status': data['status'] ?? '',
          'amount': data['amount'] ?? 0,
          'createdDate': data['createdDate']?.toDate()?.toString() ?? '',
        };
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}
