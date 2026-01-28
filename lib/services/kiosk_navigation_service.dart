import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

class KioskNavigationService {
  static final KioskNavigationService _instance = KioskNavigationService._internal();
  factory KioskNavigationService() => _instance;
  KioskNavigationService._internal();

  /// Get all deceased names available for kiosk navigation
  Future<List<Map<String, dynamic>>> getDeceasedNamesForKiosk() async {
    try {
      final query = FirebaseFirestore.instance
          .collection('registeredDeceasedUser')
          .orderBy('registeredDeceased')
          .limit(200); // Reasonable limit for kiosk display
      
      final snapshot = await query.get();
      return snapshot.docs.map((doc) => {
        'id': doc.id,
        'name': doc.data()['registeredDeceased'] ?? '',
        'section': _determineCemeterySection(doc.data()['contractID'] ?? 0),
        'street': _determineStreet(doc.data()['contractID'] ?? 0),
        'contractId': doc.data()['contractID'] ?? 0,
      }).toList();
    } catch (e) {
      if (kDebugMode) {
        print('Error fetching deceased names for kiosk: $e');
      }
      return [];
    }
  }

  /// Search deceased names by name for kiosk navigation
  Future<List<Map<String, dynamic>>> searchDeceasedForKiosk(String searchTerm) async {
    try {
      if (searchTerm.isEmpty) return [];
      
      final query = FirebaseFirestore.instance
          .collection('registeredDeceasedUser')
          .where('registeredDeceased', isGreaterThanOrEqualTo: searchTerm.toUpperCase())
          .where('registeredDeceased', isLessThan: searchTerm.toUpperCase() + 'z')
          .orderBy('registeredDeceased')
          .limit(20);
      
      final snapshot = await query.get();
      return snapshot.docs.map((doc) => {
        'id': doc.id,
        'name': doc.data()['registeredDeceased'] ?? '',
        'section': _determineCemeterySection(doc.data()['contractID'] ?? 0),
        'street': _determineStreet(doc.data()['contractID'] ?? 0),
        'contractId': doc.data()['contractID'] ?? 0,
        'navigationRoute': _getNavigationRoute(doc.data()['contractID'] ?? 0),
      }).toList();
    } catch (e) {
      if (kDebugMode) {
        print('Error searching deceased names for kiosk: $e');
      }
      return [];
    }
  }

  /// Get navigation information for the kiosk
  Map<String, dynamic> getKioskNavigationInfo() {
    return {
      'streets': [
        {
          'name': 'Left Street',
          'sections': '1-13',
          'description': 'Navigate through sections 1 to 13',
          'route': '/left-street-start',
          'color': 'green',
          'icon': 'turn_left',
        },
        {
          'name': 'Right Street', 
          'sections': '14-27',
          'description': 'Navigate through sections 14 to 27',
          'route': '/right-street-start',
          'color': 'blue',
          'icon': 'turn_right',
        },
        {
          'name': 'Top Street',
          'sections': '28-36',
          'description': 'Navigate through sections 28 to 36',
          'route': '/top-street-start',
          'color': 'orange',
          'icon': 'keyboard_arrow_up',
        },
        {
          'name': 'Main Gate',
          'sections': 'Central Hub',
          'description': 'Start from the main entrance',
          'route': '/main-gate-start',
          'color': 'red',
          'icon': 'door_front_door',
        }
      ],
      'totalSections': 36,
      'sectionRanges': {
        'Left Street': '1-13',
        'Right Street': '14-27', 
        'Top Street': '28-36',
        'Main Gate': 'Central Hub'
      }
    };
  }

  /// Determine cemetery section based on contract ID
  String _determineCemeterySection(int contractId) {
    if (contractId >= 1 && contractId <= 13) {
      return 'Section $contractId';
    } else if (contractId >= 14 && contractId <= 27) {
      return 'Section $contractId';
    } else if (contractId >= 28 && contractId <= 36) {
      return 'Section $contractId';
    } else {
      return 'Main Gate Area';
    }
  }

  /// Determine street based on contract ID
  String _determineStreet(int contractId) {
    if (contractId >= 1 && contractId <= 13) {
      return 'Left Street';
    } else if (contractId >= 14 && contractId <= 27) {
      return 'Right Street';
    } else if (contractId >= 28 && contractId <= 36) {
      return 'Top Street';
    } else {
      return 'Main Gate';
    }
  }

  /// Get navigation route based on contract ID
  String _getNavigationRoute(int contractId) {
    if (contractId >= 1 && contractId <= 13) {
      return '/left-street-start';
    } else if (contractId >= 14 && contractId <= 27) {
      return '/right-street-start';
    } else if (contractId >= 28 && contractId <= 36) {
      return '/top-street-start';
    } else {
      return '/main-gate-start';
    }
  }

  /// Get deceased names by street for organized kiosk display
  Future<Map<String, List<Map<String, dynamic>>>> getDeceasedNamesByStreet() async {
    try {
      final allNames = await getDeceasedNamesForKiosk();
      final namesByStreet = <String, List<Map<String, dynamic>>>{
        'Left Street': [],
        'Right Street': [],
        'Top Street': [],
        'Main Gate': [],
      };

      for (final deceased in allNames) {
        final street = deceased['street'] as String;
        if (namesByStreet.containsKey(street)) {
          namesByStreet[street]!.add(deceased);
        }
      }

      return namesByStreet;
    } catch (e) {
      if (kDebugMode) {
        print('Error organizing deceased names by street: $e');
      }
      return {
        'Left Street': [],
        'Right Street': [],
        'Top Street': [],
        'Main Gate': [],
      };
    }
  }
}
