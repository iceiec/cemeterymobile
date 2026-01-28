import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'eme_widget.dart' show EmeWidget;
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '/backend/backend.dart';

class EmeModel extends FlutterFlowModel<EmeWidget> {
  // QR Code generation state
  String? generatedQRData;
  String? visitorId;
  String? visitorName;
  String? visitorContactNumber;
  String? visitorAddress;
  bool isGeneratingQR = false;
  String? lastError;
  
  // Input controllers
  TextEditingController? nameController;
  FocusNode? nameFocusNode;
  TextEditingController? contactController;
  FocusNode? contactFocusNode;
  
  // Form key for validation
  GlobalKey<FormState>? formKey;

  @override
  void initState(BuildContext context) {
    _generateVisitorId();
    nameController ??= TextEditingController();
    nameFocusNode ??= FocusNode();
    contactController ??= TextEditingController();
    contactFocusNode ??= FocusNode();
    formKey ??= GlobalKey<FormState>();
  }

  @override
  void dispose() {
    nameController?.dispose();
    nameFocusNode?.dispose();
    contactController?.dispose();
    contactFocusNode?.dispose();
  }

  // Generate unique visitor ID
  void _generateVisitorId() {
    final uuid = Uuid();
    visitorId = uuid.v4();
  }

  // Generate QR code data for visitor
  Future<bool> generateQRCode() async {
    print('=== generateQRCode() called ===');
    print('isGeneratingQR: $isGeneratingQR');
    
    if (isGeneratingQR) {
      print('Already generating, returning false');
      return false;
    }
    
    lastError = null;
    isGeneratingQR = true;
    print('Set isGeneratingQR to true');

    try {
      print('Starting QR generation...');
      
      // Generate new visitor ID
      _generateVisitorId();
      print('Generated visitor ID: $visitorId');

      // Get visitor information from controllers
      visitorName = nameController?.text.trim().isNotEmpty == true 
          ? nameController!.text.trim() 
          : 'Visitor ${visitorId!.substring(0, 8)}';
      
      visitorContactNumber = contactController?.text.trim().isNotEmpty == true
          ? contactController!.text.trim()
          : '';
      
      print('Generated visitor name: $visitorName');
      print('Generated visitor contact: $visitorContactNumber');

      // Create QR data as a URL to the standalone landing site (camera-friendly)
      final encodedName = Uri.encodeQueryComponent(visitorName ?? '');
      final encodedContact = Uri.encodeQueryComponent(visitorContactNumber ?? '');
      final timestamp = DateTime.now().toIso8601String();
      generatedQRData =
          'https://tomb-nav-landing-visitorlogs.web.app/visitor-log.html?id=$visitorId&name=$encodedName&contact=$encodedContact&t=$timestamp';
      print('Generated QR data (URL): $generatedQRData');

      // Fallback safeguard
      if (generatedQRData == null || generatedQRData!.isEmpty) {
        throw Exception('Generated data is empty');
      }

      // Don't save yet - will be saved when QR is scanned and "Log Visit" is clicked

      print('QR generation successful, returning true');
      return true;
    } catch (e) {
      lastError = e.toString();
      print('Error generating QR code: $e');
      print('Stack trace: ${StackTrace.current}');
      return false;
    } finally {
      isGeneratingQR = false;
      print('Set isGeneratingQR to false');
    }
  }

  // Save visitor log to Firestore when QR is scanned
  Future<void> saveVisitorLog() async {
    if (visitorId == null || visitorName == null) return;

    try {
      await VisitorlogRecord.collection.doc().set(createVisitorlogRecordData(
        name: visitorName!,
        visitorid: visitorId!,
        email: visitorContactNumber,
        address: '', // No address field anymore
        timestamp: getCurrentTimestamp,
      ));
    } catch (e) {
      print('Error saving visitor log: $e');
    }
  }
}
