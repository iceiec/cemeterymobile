import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'scan_visitor_qr_model.dart';
export 'scan_visitor_qr_model.dart';

class ScanVisitorQrWidget extends StatefulWidget {
  const ScanVisitorQrWidget({super.key});

  static String routeName = 'ScanVisitorQR';
  static String routePath = '/scanVisitorQR';

  @override
  State<ScanVisitorQrWidget> createState() => _ScanVisitorQrWidgetState();
}

class _ScanVisitorQrWidgetState extends State<ScanVisitorQrWidget> {
  late ScanVisitorQrModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ScanVisitorQrModel());
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Web version - show message that scanner is mobile-only
    if (kIsWeb) {
      return Scaffold(
        backgroundColor: Color(0xFFF8F9FA),
        appBar: AppBar(
          backgroundColor: Color(0xFF1B5E20),
          title: Text(
            'QR Scanner',
            style: GoogleFonts.interTight(
              fontSize: 20.0,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          leading: FlutterFlowIconButton(
            borderColor: Colors.transparent,
            borderRadius: 30.0,
            buttonSize: 60.0,
            icon: Icon(
              Icons.arrow_back_rounded,
              color: Colors.white,
              size: 30.0,
            ),
            onPressed: () async {
              context.pop();
            },
          ),
        ),
        body: Center(
          child: Padding(
            padding: EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.phone_android_rounded,
                  size: 80.0,
                  color: Color(0xFF1B5E20),
                ),
                SizedBox(height: 24.0),
                Text(
                  'QR Scanner Not Available on Web',
                  style: GoogleFonts.interTight(
                    fontSize: 24.0,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1B5E20),
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 16.0),
                Text(
                  'Please use the mobile app to scan visitor QR codes. However, visitors can scan QR codes with their normal phone cameras and it will open this web app!',
                  style: GoogleFonts.inter(
                    fontSize: 16.0,
                    color: Color(0xFF757575),
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      );
    }
    
    // Mobile version - show message to download mobile app or use visitor log
    return Scaffold(
      backgroundColor: Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Color(0xFF1B5E20),
        title: Text(
          'QR Scanner',
          style: GoogleFonts.interTight(
            fontSize: 20.0,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        leading: FlutterFlowIconButton(
          borderColor: Colors.transparent,
          borderRadius: 30.0,
          buttonSize: 60.0,
          icon: Icon(
            Icons.arrow_back_rounded,
            color: Colors.white,
            size: 30.0,
          ),
          onPressed: () async {
            context.pop();
          },
        ),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.qr_code_scanner_rounded,
                size: 80.0,
                color: Color(0xFF1B5E20),
              ),
              SizedBox(height: 24.0),
              Text(
                'QR Scanner Feature',
                style: GoogleFonts.interTight(
                  fontSize: 24.0,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1B5E20),
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16.0),
              Text(
                'QR scanner is available in the native mobile app. Download the Android or iOS app to scan visitor QR codes.',
                style: GoogleFonts.inter(
                  fontSize: 16.0,
                  color: Color(0xFF757575),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
