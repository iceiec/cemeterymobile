import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'newprofile_widget.dart' show NewprofileWidget;
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '/auth/firebase_auth/auth_util.dart';

class NewprofileModel extends FlutterFlowModel<NewprofileWidget> {
  ///  Local state fields for this page.

  ContractRecord? decesaed;

  UsersRecord? beneficiary;

  // QR generation state for visitor log
  String? generatedQRData;
  String? visitorId;
  bool isGeneratingQR = false;
  String? lastError;

  @override
  void initState(BuildContext context) {
    _generateVisitorId();
  }

  @override
  void dispose() {}

  // Generate unique visitor ID
  void _generateVisitorId() {
    final uuid = Uuid();
    visitorId = uuid.v4();
  }

  // Generate QR code data using user's full name and contact number (plain text)
  Future<bool> generateQRCode(String fullName) async {
    if (isGeneratingQR) return false;
    lastError = null;
    isGeneratingQR = true;
    try {
      _generateVisitorId();
      
      // Get user's contact number from their profile
      final userContact = currentUserDocument?.phoneNumber ?? '';
      
      // Use provided full name or fallback to visitor ID
      final safeName = fullName.trim().isEmpty ? 'Visitor ${visitorId!.substring(0, 8)}' : fullName.trim();
      
      // Create QR data as a URL to the standalone landing site (camera-friendly)
      final encodedName = Uri.encodeQueryComponent(safeName);
      final encodedContact = Uri.encodeQueryComponent(userContact);
      final timestamp = DateTime.now().toIso8601String();
      generatedQRData =
          'https://tomb-nav-landing-visitorlogs.web.app/visitor-log.html?id=$visitorId&name=$encodedName&contact=$encodedContact&t=$timestamp';
      
      if (generatedQRData == null || generatedQRData!.isEmpty) {
        throw Exception('Generated data is empty');
      }
      return true;
    } catch (e) {
      lastError = e.toString();
      return false;
    } finally {
      isGeneratingQR = false;
    }
  }

}
