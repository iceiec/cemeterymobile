import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../backend/backend.dart';
import '../auth/firebase_auth/auth_util.dart';

class ContractExpirationService {
  static final ContractExpirationService _instance = ContractExpirationService._internal();
  factory ContractExpirationService() => _instance;
  ContractExpirationService._internal();

  /// Check for contracts expiring in 1 month and update user notifications
  Future<void> checkContractExpirations() async {
    try {
      final now = DateTime.now();
      final oneMonthFromNow = DateTime(now.year, now.month + 1, now.day);
      
      // Get ALL registered deceased records
      final allRecords = await FirebaseFirestore.instance
          .collection('registeredDeceasedUser')
          .get();
      
      // Check each record manually for expiration within 1 month
      for (final doc in allRecords.docs) {
        final data = doc.data();
        final expirationDate = data['deceasedDateOfExpiration'] as Timestamp?;
        final userID = data['userID'] as String?;
        final contractId = data['contractID'] as int?;
        
        if (expirationDate == null || userID == null || contractId == null) continue;
        
        final expirationDateTime = expirationDate.toDate();
        
        // Check if contract expires within 1 month
        if (expirationDateTime.isAfter(now) && expirationDateTime.isBefore(oneMonthFromNow)) {
          // Find user document by uid field instead of document ID
          final usersQuery = await FirebaseFirestore.instance
              .collection('users')
              .where('uid', isEqualTo: userID)
              .limit(1)
              .get();
          
          if (usersQuery.docs.isNotEmpty) {
            final userDocId = usersQuery.docs.first.id;
            
            // Update the user's notification
            await FirebaseFirestore.instance
                .collection('users')
                .doc(userDocId)
                .update({
              'notification': 'Your contract is due to one month. Please pay now.',
              'notifTrue': false,
            });
          }
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error checking contract expirations: $e');
      }
    }
  }

  /// Check if a newly registered contract expires within 1 month and set notification
  Future<void> checkNewContractExpiration(String userID, DateTime expirationDate) async {
    try {
      final now = DateTime.now();
      final oneMonthFromNow = DateTime(now.year, now.month + 1, now.day);
      
      // Check if contract expires within 1 month
      if (expirationDate.isAfter(now) && expirationDate.isBefore(oneMonthFromNow)) {
        // Find user document by uid field
        final usersQuery = await FirebaseFirestore.instance
            .collection('users')
            .where('uid', isEqualTo: userID)
            .limit(1)
            .get();
        
        if (usersQuery.docs.isNotEmpty) {
          final userDocId = usersQuery.docs.first.id;
          
          // Set notification
          await FirebaseFirestore.instance
              .collection('users')
              .doc(userDocId)
              .update({
            'notification': 'Your contract is due to one month. Please pay now.',
            'notifTrue': false,
          });
        }
      }
    } catch (e) {
      // Silent error handling
    }
  }

  /// Update a specific user's notification
  Future<void> _updateUserNotification(
    DocumentReference userRef,
    int contractId,
    DateTime expirationDate,
  ) async {
    try {
      await userRef.update({
        'notification': 'Your contract is due to one month. Please pay now.',
        'notifTrue': false, // Set to false to indicate notification is active
      });

      if (kDebugMode) {
        print('Updated notification for user ${userRef.id} for contract $contractId');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error updating user notification: $e');
      }
    }
  }

  /// Clear notification for the current logged-in user
  Future<void> clearUserNotification(String userId) async {
    try {
      final userRef = FirebaseFirestore.instance.collection('users').doc(userId);
      
      await userRef.update({
        'notification': FieldValue.delete(),
        'notifTrue': true, // Set to true to indicate notification is cleared
      });

      if (kDebugMode) {
        print('Cleared notification for user $userId');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error clearing user notification: $e');
      }
    }
  }

  /// Check if a contract is expired
  bool isContractExpired(DateTime expirationDate) {
    final now = DateTime.now();
    return expirationDate.isBefore(now);
  }

  /// Check if a contract expires in 1 month
  bool isContractExpiringInOneMonth(DateTime expirationDate) {
    final now = DateTime.now();
    final oneMonthFromNow = DateTime(now.year, now.month + 1, now.day);
    
    return expirationDate.isAfter(now) && expirationDate.isBefore(oneMonthFromNow);
  }

  /// Check for expired contracts and update user notifications
  Future<void> checkExpiredContracts() async {
    try {
      final now = DateTime.now();
      
      // Query registeredDeceasedUser records that are expired
      final registeredDeceasedSnapshot = await FirebaseFirestore.instance
          .collection('registeredDeceasedUser')
          .where('deceasedDateOfExpiration', isLessThan: now)
          .get();

      if (registeredDeceasedSnapshot.docs.isEmpty) {
        if (kDebugMode) {
          print('No expired contracts found');
        }
        return;
      }

      if (kDebugMode) {
        print('Found ${registeredDeceasedSnapshot.docs.length} expired contracts');
      }

      // Process each expired registered deceased user record
      for (final registeredDeceasedDoc in registeredDeceasedSnapshot.docs) {
        final registeredDeceasedData = registeredDeceasedDoc.data();
        final contractId = registeredDeceasedData['contractID'] as int?;
        final userID = registeredDeceasedData['userID'] as String?;
        final expirationDate = registeredDeceasedData['deceasedDateOfExpiration'] as Timestamp?;
        
        if (contractId == null || userID == null || expirationDate == null) continue;

        // Verify the contract exists
        final contractSnapshot = await FirebaseFirestore.instance
            .collection('contract')
            .where('contractID', isEqualTo: contractId)
            .limit(1)
            .get();

        if (contractSnapshot.docs.isNotEmpty) {
          if (kDebugMode) {
            print('Contract $contractId for user $userID is expired (expired on ${expirationDate.toDate()})');
          }
          // You can add specific logic here for expired contracts
          // For example, send different notification or update contract status
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error checking expired contracts: $e');
      }
    }
  }

  /// Format expiration date for display
  String formatExpirationDate(DateTime expirationDate) {
    final now = DateTime.now();
    final difference = expirationDate.difference(now);
    
    if (difference.inDays > 0) {
      return '${difference.inDays} day${difference.inDays == 1 ? '' : 's'} remaining';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hour${difference.inHours == 1 ? '' : 's'} remaining';
    } else {
      return 'Expires today';
    }
  }
}
