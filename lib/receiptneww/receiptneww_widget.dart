import '/auth/firebase_auth/auth_util.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'receiptneww_model.dart';
export 'receiptneww_model.dart';

class ReceiptnewwWidget extends StatefulWidget {
  const ReceiptnewwWidget({
    super.key,
    required this.amount,
    required this.bankname,
    required this.banknumber,
    required this.transactionid,
  });

  final int? amount;
  final String? bankname;
  final String? banknumber;
  final String? transactionid;

  static String routeName = 'receiptneww';
  static String routePath = '/receiptneww';

  @override
  State<ReceiptnewwWidget> createState() => _ReceiptnewwWidgetState();
}

class _ReceiptnewwWidgetState extends State<ReceiptnewwWidget> {
  late ReceiptnewwModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ReceiptnewwModel());
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Color(0xFFF8F9FA),
        appBar: responsiveVisibility(
          context: context,
          tabletLandscape: false,
          desktop: false,
        )
            ? AppBar(
                backgroundColor: Colors.white,
                automaticallyImplyLeading: false,
                elevation: 0,
                shadowColor: Colors.transparent,
                leading: FlutterFlowIconButton(
                  borderColor: Colors.transparent,
                  borderRadius: 30.0,
                  borderWidth: 1.0,
                  buttonSize: 60.0,
                  icon: Icon(
                    Icons.arrow_back_rounded,
                    color: Color(0xFF1B5E20),
                    size: 30.0,
                  ),
                  onPressed: () async {
                    context.pushNamed(NewdashboardWidget.routeName);
                  },
                ),
                title: Text(
                  'Payment Receipt',
                  style: GoogleFonts.interTight(
                    fontSize: 20.0,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1B5E20),
                    letterSpacing: -0.5,
                      ),
                ),
                actions: [],
                centerTitle: false,
              )
            : null,
        body: SafeArea(
          top: true,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                // Success Header Section
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x08000000),
                        blurRadius: 8.0,
                        offset: Offset(0.0, 2.0),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(24.0),
                    child: Column(
                      children: [
                        // Success Icon
                        Container(
                          width: 80.0,
                          height: 80.0,
                          decoration: BoxDecoration(
                            color: Color(0xFFE8F5E8),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.check_rounded,
                            color: Color(0xFF1B5E20),
                            size: 48.0,
                          ),
                        ),
                        SizedBox(height: 16.0),
                        Text(
                          'Payment Successful!',
                          style: GoogleFonts.interTight(
                            fontSize: 24.0,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1B5E20),
                            letterSpacing: -0.5,
                          ),
                        ),
                        SizedBox(height: 8.0),
                        Text(
                          'Your transaction has been completed successfully',
                          style: GoogleFonts.inter(
                            fontSize: 16.0,
                            color: Color(0xFF757575),
                            fontWeight: FontWeight.w400,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
                
                SizedBox(height: 24.0),
                
                // Receipt Card
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                    child: Container(
                      width: double.infinity,
                      constraints: BoxConstraints(
                      maxWidth: 600.0,
                      ),
                      decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20.0),
                        boxShadow: [
                          BoxShadow(
                          color: Color(0x10000000),
                          blurRadius: 20.0,
                          offset: Offset(0.0, 8.0),
                        ),
                      ],
                      border: Border.all(
                        color: Color(0xFFE8F5E8),
                        width: 1.0,
                        ),
                      ),
                      child: Padding(
                      padding: EdgeInsets.all(24.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                          // Receipt Header
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: EdgeInsets.all(12.0),
                                decoration: BoxDecoration(
                                  color: Color(0xFFE8F5E8),
                                  borderRadius: BorderRadius.circular(12.0),
                                    ),
                                    child: Icon(
                                  Icons.receipt_long_rounded,
                                  size: 24.0,
                                  color: Color(0xFF1B5E20),
                                ),
                              ),
                              SizedBox(width: 16.0),
                              Text(
                                'Payment Receipt',
                                style: GoogleFonts.interTight(
                                  fontSize: 22.0,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF1B5E20),
                                  letterSpacing: -0.5,
                                ),
                              ),
                            ],
                          ),
                          
                          SizedBox(height: 24.0),
                          
                          // Amount Section
                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.all(20.0),
                            decoration: BoxDecoration(
                              color: Color(0xFFF8F9FA),
                              borderRadius: BorderRadius.circular(16.0),
                              border: Border.all(
                                color: Color(0xFFE8F5E8),
                                width: 1.0,
                              ),
                            ),
                            child: Column(
                                children: [
                                Text(
                                  'Amount Paid',
                                  style: GoogleFonts.inter(
                                    fontSize: 14.0,
                                    color: Color(0xFF757575),
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                SizedBox(height: 8.0),
                                Text(
                                  '₱${widget!.amount?.toString()}',
                                  style: GoogleFonts.interTight(
                                    fontSize: 36.0,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF1B5E20),
                                    letterSpacing: -1.0,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          
                          SizedBox(height: 24.0),
                          
                          // Transaction Details
                          _buildDetailRow('Transaction ID', widget!.transactionid ?? 'N/A'),
                          _buildDetailRow('Bank', 'Land Bank of the Philippines'),
                          _buildDetailRow('Account Name', 'Municipality of Baliwag'),
                          _buildDetailRow('Account Number', '0101-2407-03'),
                          
                          SizedBox(height: 24.0),
                          
                          // Payment Flow Visualization
                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.all(20.0),
                            decoration: BoxDecoration(
                              color: Color(0xFFF8F9FA),
                              borderRadius: BorderRadius.circular(16.0),
                              border: Border.all(
                                color: Color(0xFFE8F5E8),
                                width: 1.0,
                              ),
                            ),
                              child: Column(
                                children: [
                                  Text(
                                  'Payment Flow',
                                  style: GoogleFonts.inter(
                                    fontSize: 16.0,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF1B5E20),
                                  ),
                                ),
                                SizedBox(height: 20.0),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    // Sender
                                    Column(
                                      children: [
                                        Container(
                                          width: 60.0,
                                          height: 60.0,
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                              color: Color(0xFF1B5E20),
                                              width: 2.0,
                                            ),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Color(0x20000000),
                                                blurRadius: 8.0,
                                                offset: Offset(0.0, 4.0),
                                              ),
                                            ],
                                          ),
                                          child: AuthUserStreamWidget(
                                            builder: (context) => ClipRRect(
                                              borderRadius: BorderRadius.circular(30.0),
                                              child: Image.network(
                                                currentUserPhoto,
                                                width: 60.0,
                                                height: 60.0,
                                                fit: BoxFit.cover,
                                                errorBuilder: (context, error, stackTrace) {
                                                  return Icon(
                                                    Icons.person_rounded,
                                                    size: 32.0,
                                                    color: Color(0xFF1B5E20),
                                                  );
                                                },
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(height: 8.0),
                                        Text(
                                          'You',
                                          style: GoogleFonts.inter(
                                            fontSize: 12.0,
                                            fontWeight: FontWeight.w500,
                                            color: Color(0xFF757575),
                                          ),
                                        ),
                                        AuthUserStreamWidget(
                                          builder: (context) => Text(
                                            currentUserDisplayName,
                                            style: GoogleFonts.inter(
                                              fontSize: 10.0,
                                              fontWeight: FontWeight.w400,
                                              color: Color(0xFF757575),
                                            ),
                                            textAlign: TextAlign.center,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ],
                                        ),
                                    
                                    // Arrow
                                    Container(
                                      width: 80.0,
                                      height: 2.0,
                                      decoration: BoxDecoration(
                                        color: Color(0xFFE8F5E8),
                                        borderRadius: BorderRadius.circular(1.0),
                                      ),
                                    ),
                                    
                                    // Arrow Icon
                                    Container(
                                      width: 40.0,
                                      height: 40.0,
                                      decoration: BoxDecoration(
                                        color: Color(0xFF1B5E20),
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(
                                        Icons.arrow_forward_rounded,
                                        color: Colors.white,
                                        size: 24.0,
                                      ),
                                    ),
                                    
                                    // Arrow
                                    Container(
                                      width: 80.0,
                                      height: 2.0,
                                      decoration: BoxDecoration(
                                        color: Color(0xFFE8F5E8),
                                        borderRadius: BorderRadius.circular(1.0),
                                      ),
                                    ),
                                    
                                    // Recipient
                                    Column(
                                      children: [
                                        Container(
                                          width: 60.0,
                                          height: 60.0,
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                              color: Color(0xFF1B5E20),
                                              width: 2.0,
                                            ),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Color(0x20000000),
                                                blurRadius: 8.0,
                                                offset: Offset(0.0, 4.0),
                                              ),
                                            ],
                                          ),
                                          child: Padding(
                                            padding: EdgeInsets.all(8.0),
                                            child: ClipRRect(
                                              borderRadius: BorderRadius.circular(30.0),
                                              child: Image.asset(
                                                'assets/images/logo.png',
                                                width: 60.0,
                                                height: 60.0,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(height: 8.0),
                                        Text(
                                          'Municipality',
                                          style: GoogleFonts.inter(
                                            fontSize: 12.0,
                                            fontWeight: FontWeight.w500,
                                            color: Color(0xFF757575),
                                          ),
                                        ),
                                        Text(
                                          'of Baliwag',
                                          style: GoogleFonts.inter(
                                            fontSize: 10.0,
                                            fontWeight: FontWeight.w400,
                                            color: Color(0xFF757575),
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          
                          SizedBox(height: 24.0),
                          
                          // Action Buttons
                          Row(
                            children: [
                              Expanded(
                                child: Container(
                                  height: 50.0,
                                  child: FFButtonWidget(
                                    onPressed: () async {
                                      // Add download receipt functionality
                                    },
                                    text: 'Download Receipt',
                                    options: FFButtonOptions(
                                      height: 50.0,
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          16.0, 0.0, 16.0, 0.0),
                                      iconPadding:
                                          EdgeInsetsDirectional.fromSTEB(
                                              0.0, 0.0, 0.0, 0.0),
                                      color: Color(0xFF1B5E20),
                                      textStyle: GoogleFonts.interTight(
                                        fontSize: 16.0,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                        letterSpacing: 0.0,
                                        fontStyle: FontStyle.normal,
                                      ),
                                      elevation: 2.0,
                                      borderRadius: BorderRadius.circular(12.0),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 16.0),
                              Expanded(
                                child: Container(
                                  height: 50.0,
                                  child: FFButtonWidget(
                                    onPressed: () async {
                                      context.pushNamed(NewdashboardWidget.routeName);
                                    },
                                    text: 'Back to Dashboard',
                                    options: FFButtonOptions(
                                      height: 50.0,
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          16.0, 0.0, 16.0, 0.0),
                                      iconPadding:
                                          EdgeInsetsDirectional.fromSTEB(
                                              0.0, 0.0, 0.0, 0.0),
                                      color: Colors.white,
                                      textStyle: GoogleFonts.interTight(
                                        fontSize: 16.0,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF1B5E20),
                                        letterSpacing: 0.0,
                                        fontStyle: FontStyle.normal,
                                      ),
                                      elevation: 0.0,
                                      borderRadius: BorderRadius.circular(12.0),
                                      borderSide: BorderSide(
                                        color: Color(0xFF1B5E20),
                                        width: 2.0,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                
                SizedBox(height: 32.0),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 14.0,
                color: Color(0xFF757575),
                fontWeight: FontWeight.w500,
                letterSpacing: 0.5,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: GoogleFonts.inter(
                fontSize: 16.0,
                color: Color(0xFF1B5E20),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
