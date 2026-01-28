import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../auth/firebase_auth/auth_util.dart';
import '../backend/backend.dart';

class AuditTrailService {
  static final AuditTrailService _instance = AuditTrailService._internal();
  factory AuditTrailService() => _instance;
  AuditTrailService._internal();

  /// Log a user action to the audit trail
  Future<void> logAction({
    required String action,
    String? details,
    Map<String, dynamic>? additionalData,
  }) async {
    try {
      if (!loggedIn) {
        if (kDebugMode) {
          print('AuditTrailService: User not logged in, skipping audit log');
        }
        return;
      }

      final userInfo = await _getUserInfo();
      final ipInfo = await _getIpInfo();
      final deviceInfo = _getDeviceInfo();

      final auditData = createAuditRecordData(
        name: userInfo['name'] ?? 'Unknown User',
        action: action,
        timestamp: DateTime.now(),
        ipAddress: ipInfo['ipAddress'] ?? 'unknown',
        userEmail: userInfo['email'] ?? '',
        userId: userInfo['userId'] ?? '',
        userType: userInfo['userType'] ?? 'user',
        details: details,
        deviceInfo: deviceInfo,
        publicIp: ipInfo['publicIp'] ?? 'unknown',
        localIp: ipInfo['localIp'] ?? 'unknown',
        ipLocation: ipInfo['ipLocation'] ?? 'unknown',
      );

      // Add additional data if provided
      if (additionalData != null) {
        auditData.addAll(additionalData);
      }

      await AuditRecord.collection.add(auditData);

      if (kDebugMode) {
        print('AuditTrailService: Logged action "$action" for user ${userInfo['name']}');
      }
    } catch (e) {
      if (kDebugMode) {
        print('AuditTrailService: Error logging action: $e');
      }
      // Don't throw error to avoid breaking the main functionality
    }
  }

  /// Get current user information
  Future<Map<String, String>> _getUserInfo() async {
    try {
      // Get the full name from the user document, with fallbacks
      String fullName = 'Unknown User';
      
      if (currentUserDocument != null) {
        // Try fullname field first (most complete)
        if (currentUserDocument!.fullname.isNotEmpty) {
          fullName = currentUserDocument!.fullname;
        }
        // Fallback to display_name if fullname is empty
        else if (currentUserDocument!.displayName.isNotEmpty) {
          fullName = currentUserDocument!.displayName;
        }
        // Fallback to currentUserDisplayName if both are empty
        else if (currentUserDisplayName.isNotEmpty) {
          fullName = currentUserDisplayName;
        }
      }
      // If no user document, try currentUserDisplayName
      else if (currentUserDisplayName.isNotEmpty) {
        fullName = currentUserDisplayName;
      }

      if (kDebugMode) {
        print('AuditTrailService: User name resolved as: "$fullName"');
        if (currentUserDocument != null) {
          print('AuditTrailService: fullname="${currentUserDocument!.fullname}", displayName="${currentUserDocument!.displayName}"');
        }
        print('AuditTrailService: currentUserDisplayName="$currentUserDisplayName"');
      }

      return {
        'name': fullName,
        'email': currentUserEmail.isNotEmpty ? currentUserEmail : 'unknown@example.com',
        'userId': currentUserUid.isNotEmpty ? currentUserUid : 'unknown',
        'userType': currentUserDocument?.type ?? 'user',
      };
    } catch (e) {
      if (kDebugMode) {
        print('AuditTrailService: Error getting user info: $e');
      }
      return {
        'name': 'Unknown User',
        'email': 'unknown@example.com',
        'userId': 'unknown',
        'userType': 'user',
      };
    }
  }

  /// Get comprehensive IP information
  Future<Map<String, String>> _getIpInfo() async {
    final Map<String, String> ipInfo = {
      'ipAddress': 'unknown',
      'publicIp': 'unknown',
      'localIp': 'unknown',
      'ipLocation': 'unknown',
    };

    try {
      // Get public IP and location
      final publicIpData = await _getPublicIpWithLocation();
      ipInfo['publicIp'] = publicIpData['ip'] ?? 'unknown';
      ipInfo['ipLocation'] = publicIpData['location'] ?? 'unknown';
      ipInfo['ipAddress'] = publicIpData['ip'] ?? 'unknown'; // Keep for backward compatibility

      // Get local IP (platform-specific)
      ipInfo['localIp'] = await _getLocalIp();

      if (kDebugMode) {
        print('AuditTrailService: IP Info - Public: ${ipInfo['publicIp']}, Local: ${ipInfo['localIp']}, Location: ${ipInfo['ipLocation']}');
      }
    } catch (e) {
      if (kDebugMode) {
        print('AuditTrailService: Error getting IP info: $e');
      }
    }

    return ipInfo;
  }

  /// Get IP address using multiple methods (legacy method for backward compatibility)
  Future<String> _getIpAddress() async {
    try {
      // Method 1: Try multiple IP detection services (works on both web and mobile)
      final List<String> ipServices = [
        'https://api.ipify.org?format=json',
        'https://ipapi.co/json/',
        'https://ipinfo.io/json',
        'https://api.my-ip.io/ip.json',
      ];

      for (String service in ipServices) {
        try {
          final response = await http.get(
            Uri.parse(service),
            headers: {'Content-Type': 'application/json'},
          ).timeout(const Duration(seconds: 3));
          
          if (response.statusCode == 200) {
            final data = json.decode(response.body);
            String? ip;
            
            // Handle different response formats
            if (data is Map<String, dynamic>) {
              ip = data['ip'] ?? data['query'] ?? data['origin'];
            }
            
            if (ip != null && ip.isNotEmpty && ip != '127.0.0.1') {
              if (kDebugMode) {
                print('AuditTrailService: IP detected via $service: $ip');
              }
              return ip;
            }
          }
        } catch (e) {
          if (kDebugMode) {
            print('AuditTrailService: Error with $service: $e');
          }
          continue; // Try next service
        }
      }

      // Method 2: Platform-specific fallbacks
      if (kIsWeb) {
        return 'web-client-unknown-ip';
      } else {
        return 'mobile-client-unknown-ip';
      }
    } catch (e) {
      if (kDebugMode) {
        print('AuditTrailService: Error getting IP address: $e');
      }
      return 'unknown';
    }
  }

  /// Get public IP with location information
  Future<Map<String, String>> _getPublicIpWithLocation() async {
    try {
      // Try ipapi.co first as it provides location data
      final response = await http.get(
        Uri.parse('https://ipapi.co/json/'),
        headers: {'Content-Type': 'application/json'},
      ).timeout(const Duration(seconds: 5));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        String ip = data['ip'] ?? 'unknown';
        String location = 'unknown';
        
        // Build location string from available data
        final List<String> locationParts = [];
        if (data['city'] != null) locationParts.add(data['city']);
        if (data['region'] != null) locationParts.add(data['region']);
        if (data['country_name'] != null) locationParts.add(data['country_name']);
        
        if (locationParts.isNotEmpty) {
          location = locationParts.join(', ');
        }
        
        return {'ip': ip, 'location': location};
      }
    } catch (e) {
      if (kDebugMode) {
        print('AuditTrailService: Error getting IP with location: $e');
      }
    }

    // Fallback to basic IP detection
    final basicIp = await _getIpAddress();
    return {'ip': basicIp, 'location': 'unknown'};
  }

  /// Get local IP address (platform-specific)
  Future<String> _getLocalIp() async {
    try {
      if (kIsWeb) {
        // For web, we can't easily get local IP due to browser security
        return 'web-local-unknown';
      } else {
        // For mobile, we could use packages like 'network_info_plus'
        // For now, return a generic identifier
        return 'mobile-local-unknown';
      }
    } catch (e) {
      if (kDebugMode) {
        print('AuditTrailService: Error getting local IP: $e');
      }
      return 'unknown';
    }
  }

  /// Get device information
  String _getDeviceInfo() {
    try {
      if (kIsWeb) {
        // For web, we'll use a simpler approach without dart:html
        return 'Web Browser - ${defaultTargetPlatform.name}';
      } else {
        return 'Mobile App - ${defaultTargetPlatform.name}';
      }
    } catch (e) {
      if (kDebugMode) {
        print('AuditTrailService: Error getting device info: $e');
      }
      return 'Unknown Device';
    }
  }

  /// Log dashboard actions
  Future<void> logDashboardAction(String action, {String? details}) async {
    await logAction(
      action: 'DASHBOARD_$action',
      details: details,
    );
  }

  /// Log payment actions
  Future<void> logPaymentAction(String action, {String? details, int? contractId, double? amount}) async {
    final additionalData = <String, dynamic>{};
    if (contractId != null) additionalData['contractId'] = contractId;
    if (amount != null) additionalData['amount'] = amount;

    await logAction(
      action: 'PAYMENT_$action',
      details: details,
      additionalData: additionalData.isNotEmpty ? additionalData : null,
    );
  }

  /// Log registration actions
  Future<void> logRegistrationAction(String action, {String? details, int? contractId}) async {
    final additionalData = <String, dynamic>{};
    if (contractId != null) additionalData['contractId'] = contractId;

    await logAction(
      action: 'REGISTRATION_$action',
      details: details,
      additionalData: additionalData.isNotEmpty ? additionalData : null,
    );
  }

  /// Log profile actions
  Future<void> logProfileAction(String action, {String? details}) async {
    await logAction(
      action: 'PROFILE_$action',
      details: details,
    );
  }

  /// Log navigation actions
  Future<void> logNavigationAction(String action, {String? details}) async {
    await logAction(
      action: 'NAVIGATION_$action',
      details: details,
    );
  }

  /// Log authentication actions
  Future<void> logAuthAction(String action, {String? details}) async {
    await logAction(
      action: 'AUTH_$action',
      details: details,
    );
  }

  /// Log admin actions
  Future<void> logAdminAction(String action, {String? details, Map<String, dynamic>? additionalData}) async {
    await logAction(
      action: 'ADMIN_$action',
      details: details,
      additionalData: additionalData,
    );
  }

  /// Get audit trail for a specific user
  Future<List<AuditRecord>> getUserAuditTrail(String userId, {int limit = 50}) async {
    try {
      final query = AuditRecord.collection
          .where('userId', isEqualTo: userId)
          .orderBy('timestamp', descending: true)
          .limit(limit);

      final snapshot = await query.get();
      return snapshot.docs.map((doc) => AuditRecord.fromSnapshot(doc)).toList();
    } catch (e) {
      if (kDebugMode) {
        print('AuditTrailService: Error getting user audit trail: $e');
      }
      return [];
    }
  }

  /// Get audit trail for a specific action type
  Future<List<AuditRecord>> getActionAuditTrail(String actionType, {int limit = 50}) async {
    try {
      final query = AuditRecord.collection
          .where('action', isGreaterThanOrEqualTo: actionType)
          .where('action', isLessThan: '${actionType}z')
          .orderBy('action')
          .orderBy('timestamp', descending: true)
          .limit(limit);

      final snapshot = await query.get();
      return snapshot.docs.map((doc) => AuditRecord.fromSnapshot(doc)).toList();
    } catch (e) {
      if (kDebugMode) {
        print('AuditTrailService: Error getting action audit trail: $e');
      }
      return [];
    }
  }

  /// Get recent audit trail entries
  Future<List<AuditRecord>> getRecentAuditTrail({int limit = 100}) async {
    try {
      final query = AuditRecord.collection
          .orderBy('timestamp', descending: true)
          .limit(limit);

      final snapshot = await query.get();
      return snapshot.docs.map((doc) => AuditRecord.fromSnapshot(doc)).toList();
    } catch (e) {
      if (kDebugMode) {
        print('AuditTrailService: Error getting recent audit trail: $e');
      }
      return [];
    }
  }
}
