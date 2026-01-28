import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

export 'dart:async' show StreamSubscription;
export 'package:cloud_firestore/cloud_firestore.dart' hide Order;
export 'package:firebase_core/firebase_core.dart';

/// Simplified Firestore utilities for 360 navigation
class FirestoreUtil {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  
  /// Get Firestore instance
  static FirebaseFirestore get instance => _firestore;
  
  /// Query collection count
  static Future<int> queryCollectionCount(
    Query collection, {
    Query Function(Query)? queryBuilder,
    int limit = -1,
  }) async {
    final builder = queryBuilder ?? (q) => q;
    var query = builder(collection);
    if (limit > 0) {
      query = query.limit(limit);
    }
    
    try {
      final snapshot = await query.count().get();
      return snapshot.count ?? 0;
    } catch (e) {
      print('Error querying collection: $e');
      return 0;
    }
  }
  
  /// Query collection as stream
  static Stream<List<Map<String, dynamic>>> queryCollection(
    Query collection, {
    Query Function(Query)? queryBuilder,
    int limit = -1,
    bool singleRecord = false,
  }) {
    final builder = queryBuilder ?? (q) => q;
    var query = builder(collection);
    if (limit > 0 || singleRecord) {
      query = query.limit(singleRecord ? 1 : limit);
    }
    
    return query.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        data['id'] = doc.id;
        return data;
      }).toList();
    }).handleError((err) {
      print('Error querying collection: $err');
      return <Map<String, dynamic>>[];
    });
  }
  
  /// Query collection once
  static Future<List<Map<String, dynamic>>> queryCollectionOnce(
    Query collection, {
    Query Function(Query)? queryBuilder,
    int limit = -1,
    bool singleRecord = false,
  }) async {
    final builder = queryBuilder ?? (q) => q;
    var query = builder(collection);
    if (limit > 0 || singleRecord) {
      query = query.limit(singleRecord ? 1 : limit);
    }
    
    try {
      final snapshot = await query.get();
      return snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        data['id'] = doc.id;
        return data;
      }).toList();
    } catch (e) {
      print('Error querying collection: $e');
      return [];
    }
  }
}

/// Filter utilities
class FilterUtil {
  static Filter filterIn(String field, List? list) => (list?.isEmpty ?? true)
      ? Filter(field, whereIn: null)
      : Filter(field, whereIn: list);

  static Filter filterArrayContainsAny(String field, List? list) =>
      (list?.isEmpty ?? true)
          ? Filter(field, arrayContainsAny: null)
          : Filter(field, arrayContainsAny: list);
}

/// Query extension utilities
extension QueryExtension on Query {
  Query whereIn(String field, List? list) => (list?.isEmpty ?? true)
      ? where(field, whereIn: null)
      : where(field, whereIn: list);

  Query whereNotIn(String field, List? list) => (list?.isEmpty ?? true)
      ? where(field, whereNotIn: null)
      : where(field, whereNotIn: list);

  Query whereArrayContainsAny(String field, List? list) =>
      (list?.isEmpty ?? true)
          ? where(field, arrayContainsAny: null)
          : where(field, arrayContainsAny: list);
}

/// Firestore page utility
class FirestorePage<T> {
  final List<T> data;
  final Stream<List<T>>? dataStream;
  final DocumentSnapshot? nextPageMarker;

  FirestorePage(this.data, this.dataStream, this.nextPageMarker);
}

/// Query collection with pagination
Future<FirestorePage<Map<String, dynamic>>> queryCollectionPage(
  Query collection, {
  Query Function(Query)? queryBuilder,
  DocumentSnapshot? nextPageMarker,
  required int pageSize,
  required bool isStream,
}) async {
  final builder = queryBuilder ?? (q) => q;
  var query = builder(collection).limit(pageSize);
  if (nextPageMarker != null) {
    query = query.startAfterDocument(nextPageMarker);
  }
  
  Stream<QuerySnapshot>? docSnapshotStream;
  QuerySnapshot docSnapshot;
  
  if (isStream) {
    docSnapshotStream = query.snapshots();
    docSnapshot = await docSnapshotStream.first;
  } else {
    docSnapshot = await query.get();
  }
  
  final getDocs = (QuerySnapshot s) => s.docs.map((d) {
    final data = d.data() as Map<String, dynamic>;
    data['id'] = d.id;
    return data;
  }).toList();
  
  final data = getDocs(docSnapshot);
  final dataStream = docSnapshotStream?.map(getDocs);
  final nextPageToken = docSnapshot.docs.isEmpty ? null : docSnapshot.docs.last;
  
  return FirestorePage(data, dataStream, nextPageToken);
}

/// User management utilities
class UserUtil {
  static User? get currentUser => FirebaseAuth.instance.currentUser;
  
  /// Create user document if it doesn't exist
  static Future<void> maybeCreateUser(User user) async {
    final userRef = FirestoreUtil.instance.collection('users').doc(user.uid);
    final userExists = await userRef.get().then((doc) => doc.exists);
    
    if (userExists) {
      return;
    }
    
    final userData = {
      'email': user.email ?? '',
      'displayName': user.displayName ?? '',
      'photoUrl': user.photoURL ?? '',
      'uid': user.uid,
      'phoneNumber': user.phoneNumber ?? '',
      'createdTime': FieldValue.serverTimestamp(),
      'notifTrue': true,
    };
    
    await userRef.set(userData);
  }
  
  /// Update user document
  static Future<void> updateUserDocument({String? email}) async {
    final user = currentUser;
    if (user == null) return;
    
    final userRef = FirestoreUtil.instance.collection('users').doc(user.uid);
    final updateData = <String, dynamic>{};
    
    if (email != null) {
      updateData['email'] = email;
    }
    
    if (updateData.isNotEmpty) {
      await userRef.update(updateData);
    }
  }
}