import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'newdashboard_widget.dart' show NewdashboardWidget;
import 'package:flutter/material.dart';
import '../services/contract_expiration_service.dart';
import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:async';

class NewdashboardModel extends FlutterFlowModel<NewdashboardWidget> {
  // Visitor log features removed as part of revert
  StreamSubscription<QuerySnapshot>? _visitorLogSubscription;
  
  @override
  void initState(BuildContext context) {
    // Check for contract expirations when dashboard loads
    _checkContractExpirations();
    
    // Visitor log listener disabled (reverted)
  }

  @override
  void dispose() {
    _visitorLogSubscription?.cancel();
  }

  // Check for contract expirations when dashboard loads
  Future<void> _checkContractExpirations() async {
    try {
      // Check for contracts expiring in 1 month
      await ContractExpirationService().checkContractExpirations();
      
      // Check for expired contracts
      await ContractExpirationService().checkExpiredContracts();
      
      if (kDebugMode) {
        print('Contract expiration check completed on dashboard load');
        print('Checked for contracts expiring in 1 month and expired contracts');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error checking contract expirations on dashboard load: $e');
      }
    }
  }

  // Visitor log listener removed as part of revert
  // void _startVisitorLogListener(BuildContext context) {}

  // Visitor log snackbar removed as part of revert
  // void _showVisitorLogNotification(BuildContext context, Map<String, dynamic> logData) {}

  // Visitor notification saving removed as part of revert
  // Future<void> _saveVisitorNotificationToFirestore(String visitorName, String contactNumber, String visitorId) async {}
}
