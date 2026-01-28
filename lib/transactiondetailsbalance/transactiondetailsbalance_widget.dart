import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:cloud_functions/cloud_functions.dart';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'transactiondetailsbalance_model.dart';
export 'transactiondetailsbalance_model.dart';

class TransactiondetailsbalanceWidget extends StatefulWidget {
  const TransactiondetailsbalanceWidget({
    super.key,
    required this.amount,
    required this.contractid,
    required this.years,
    required this.type,
    required this.locationtype,
    this.deceasedName,
  });

  final int? amount;
  final int? contractid;
  final int? years;
  final String? type;
  final String? locationtype;
  final String? deceasedName;

  static String routeName = 'transactiondetailsbalance';
  static String routePath = '/transactiondetailsbalance';

  @override
  State<TransactiondetailsbalanceWidget> createState() =>
      _TransactiondetailsbalanceWidgetState();
}

class _TransactiondetailsbalanceWidgetState
    extends State<TransactiondetailsbalanceWidget> {
  late TransactiondetailsbalanceModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  
  // PayMongo API Configuration
  static const String _paymongoSecretKey = 'sk_test_zqACZTA4jC8zJaKeRqPyNvwv';
  static const String _paymongoBaseUrl = 'https://api.paymongo.com/v1';

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TransactiondetailsbalanceModel());
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<ContractRecord>>(
      stream: queryContractRecord(
        queryBuilder: (contractRecord) => contractRecord.where(
          'contractID',
          isEqualTo: widget.contractid,
        ),
      ),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: Color(0xFFF8F9FA),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 80.0,
                    height: 80.0,
                    decoration: BoxDecoration(
                      color: Color(0xFFE8F5E8),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.account_balance_wallet_rounded,
                      color: Color(0xFF1B5E20),
                      size: 40.0,
                    ),
                  ),
                  SizedBox(height: 24.0),
                  Text(
                    'Loading balance details...',
                    style: GoogleFonts.inter(
                      fontSize: 18.0,
                      color: Color(0xFF1B5E20),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 8.0),
                  Text(
                    'Please wait while we fetch your information',
                    style: GoogleFonts.inter(
                      fontSize: 14.0,
                      color: Color(0xFF757575),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        List<ContractRecord> contractRecordList = snapshot.data!;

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
                    ) &&
                    (MediaQuery.sizeOf(context).width <= 991.0)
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
                        context.pop();
                      },
                    ),
                    title: Text(
                      'Balance Details',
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
            body: responsiveVisibility(
              context: context,
              phone: false,
              tablet: false,
            ) ? Row(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Desktop Sidebar
                  Container(
                    width: 280.0,
                    height: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border(
                        right: BorderSide(
                          color: Color(0xFFE8F5E8),
                        width: 1.0,
                      ),
                    ),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x08000000),
                          blurRadius: 8.0,
                          offset: Offset(2.0, 0.0),
                                ),
                              ],
                            ),
                    child: _buildSidebar(),
                  ),
                
                // Main Content
                          Expanded(
                  child: SingleChildScrollView(
                            child: Column(
                              children: [
                        // Header Section
                        Container(
                                    width: double.infinity,
                          padding: EdgeInsets.all(24.0),
                                    decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border(
                              bottom: BorderSide(
                                color: Color(0xFFE8F5E8),
                                width: 1.0,
                              ),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                              // Breadcrumb
                              if (responsiveVisibility(
                                context: context,
                                phone: false,
                                tablet: false,
                              ))
                                Row(
                                        children: [
                                    FlutterFlowIconButton(
                                      borderColor: Colors.transparent,
                                      borderRadius: 20.0,
                                      borderWidth: 1.0,
                                      buttonSize: 40.0,
                                      icon: Icon(
                                        Icons.home_rounded,
                                        color: Color(0xFF757575),
                                        size: 20.0,
                                      ),
                                      onPressed: () {},
                                    ),
                                          Icon(
                                      Icons.chevron_right_rounded,
                                      color: Color(0xFF757575),
                                      size: 16.0,
                                          ),
                                          Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 12.0,
                                        vertical: 6.0,
                                      ),
                                    decoration: BoxDecoration(
                                        color: Color(0xFFE8F5E8),
                                        borderRadius: BorderRadius.circular(8.0),
                                        border: Border.all(
                                          color: Color(0xFF1B5E20),
                                          width: 1.0,
                                        ),
                                      ),
                                            child: Text(
                                        'Balance Details',
                                        style: GoogleFonts.inter(
                                          fontSize: 12.0,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFF1B5E20),
                                                      ),
                                            ),
                                          ),
                                        ],
                                      ),
                              
                              SizedBox(height: 16.0),
                              
                              // Page Title
                              Text(
                                'Balance Payment',
                                style: GoogleFonts.interTight(
                                  fontSize: 28.0,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF1B5E20),
                                  letterSpacing: -1.0,
                                ),
                              ),
                              SizedBox(height: 8.0),
                              Text(
                                'Review and complete your balance payment',
                                style: GoogleFonts.inter(
                                  fontSize: 16.0,
                                  color: Color(0xFF757575),
                                  fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                        
                        // Main Content Cards
                          Padding(
                          padding: EdgeInsets.fromLTRB(24.0, 24.0, 24.0, 0.0),
                            child: Column(
                              children: [
                              // Main Details
                                Container(
                                  width: double.infinity,
                                    child: Column(
                                  children: [
                                    // Amount Card
                                    _buildInfoCard(
                                      title: 'Payment Amount',
                                      icon: Icons.payment_rounded,
                                      child: Column(
                                      children: [
                                        Text(
                                            '₱${widget.amount?.toString()}',
                                            style: GoogleFonts.interTight(
                                              fontSize: 32.0,
                                              fontWeight: FontWeight.w700,
                                              color: Color(0xFF1B5E20),
                                            ),
                                          ),
                                          SizedBox(height: 8.0),
                                        Text(
                                            'Balance payment for ${widget.type ?? 'N/A'}',
                                            style: GoogleFonts.inter(
                                              fontSize: 14.0,
                                              color: Color(0xFF757575),
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                    
                                    SizedBox(height: 24.0),
                                    
                                    // Recipient Details Card
                                    _buildInfoCard(
                                      title: 'Recipient Details',
                                      icon: Icons.account_balance_rounded,
                                      child: Column(
                                        children: [
                                          if (widget.deceasedName != null && widget.deceasedName!.isNotEmpty)
                                            _buildDetailRow('Deceased', widget.deceasedName!),
                                          _buildDetailRow('Bank', 'Land Bank of the Philippines'),
                                          _buildDetailRow('Account Name', 'Municipality of Baliwag'),
                                          _buildDetailRow('Account Number', '0101-2407-03'),
                              ],
                            ),
                          ),
                                    
                                    SizedBox(height: 24.0),
                                    
                                    // Transaction Details Card
                                    _buildInfoCard(
                                      title: 'Transaction Details',
                                      icon: Icons.receipt_rounded,
                                      child: Column(
                              children: [
                                          _buildDetailRow('Deceased', _getDeceasedName(contractRecordList.lastOrNull)),
                                          _buildDetailRow('Applicant', _getLatestApplicantName(contractRecordList.lastOrNull)),
                                          _buildDetailRow('Date', dateTimeFormat("yMMMd", getCurrentTimestamp)),
                                          _buildDetailRow('Currency', 'PHP'),
                                          _buildDetailRow('Type', widget.type ?? 'N/A'),
                                          _buildDetailRow('Location Type', widget.locationtype ?? 'N/A'),
                              ],
                            ),
                          ),
                                    
                                    SizedBox(height: 24.0),
                                    
                                    // Payment Summary Card
                                    _buildInfoCard(
                                      title: 'Payment Summary',
                                      icon: Icons.calculate_rounded,
                        child: Column(
                          children: [
                                          _buildDetailRow('Current Balance', valueOrDefault<String>(
                                            contractRecordList.lastOrNull?.balance.toString(),
                                            'N/A',
                                          )),
                                          _buildDetailRow('Payment Amount', '₱${widget.amount?.toString()}'),
                                          Divider(height: 24.0, color: Color(0xFFE8F5E8)),
                            Container(
                                            padding: EdgeInsets.all(20.0),
                                                  decoration: BoxDecoration(
                                              color: Color(0xFF1B5E20),
                                              borderRadius: BorderRadius.circular(16.0),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Color(0x20000000),
                                                  blurRadius: 12.0,
                                                  offset: Offset(0.0, 4.0),
                                              ),
                                            ],
                                          ),
                                          child: Column(
                                                  children: [
                                                    Text(
                                                  'Remaining Balance',
                                                  style: GoogleFonts.inter(
                                                    fontSize: 16.0,
                                                    fontWeight: FontWeight.w500,
                                                    color: Colors.white70,
                                                  ),
                                                ),
                                                SizedBox(height: 8.0),
                                                    Text(
                                                  '₱${functions.calculateBalance(widget.amount, contractRecordList.lastOrNull?.balance).toString()}',
                                                  style: GoogleFonts.interTight(
                                                    fontSize: 32.0,
                                                    fontWeight: FontWeight.w700,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                                SizedBox(height: 8.0),
                                                    Text(
                                                  'Balance payment for ${widget.type ?? 'N/A'}',
                                                  style: GoogleFonts.inter(
                                                    fontSize: 14.0,
                                                    fontWeight: FontWeight.w400,
                                                    color: Colors.white70,
                                                  ),
                                                ),
                                              ],
                                                          ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                    
                                    SizedBox(height: 32.0),
                                    
                                    // Action Buttons
                                    Row(
                                                  children: [
                                        Expanded(
                                          child: Container(
                                            height: 56.0,
                                            child: FFButtonWidget(
                                              onPressed: () async {
                                                context.safePop();
                                              },
                                              text: 'Cancel',
                                              options: FFButtonOptions(
                                                height: 56.0,
                                                padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                                                iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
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
                                        SizedBox(width: 16.0),
                                        Expanded(
                                          child: Container(
                                            height: 56.0,
                                            child: FFButtonWidget(
                                              onPressed: () async {
                                                await _processPayment(contractRecordList);
                                              },
                                              text: 'Pay Now',
                                              options: FFButtonOptions(
                                                height: 56.0,
                                                padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                                                iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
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
                                                  ],
                                                ),
                                                
                                                // Test Email Button (for debugging)
                                                SizedBox(height: 16.0),
                                                Container(
                                                  width: double.infinity,
                                                  child: FFButtonWidget(
                                                    onPressed: () async {
                                                      await _testEmail();
                                                    },
                                                    text: 'Test Email (Debug)',
                                                    options: FFButtonOptions(
                                                      height: 48.0,
                                                      padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                                                      iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                                                      color: Color(0xFF757575),
                                                      textStyle: GoogleFonts.interTight(
                                                        fontSize: 14.0,
                                                        fontWeight: FontWeight.w600,
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                        fontStyle: FontStyle.normal,
                                                      ),
                                                      elevation: 1.0,
                                                      borderRadius: BorderRadius.circular(8.0),
                                                    ),
                                                  ),
                                                ),
                                  ],
                                ),
                                                ),
                                  ],
                                ),
                              ),
                              
                        // Bottom padding for scroll
                        SizedBox(height: 32.0),
                      ],
                    ),
                                                          ),
                                                    ),
                                                  ],
                                                ) : SingleChildScrollView(
                  child: Column(
                    children: [
                      // Header Section
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(24.0),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border(
                            bottom: BorderSide(
                              color: Color(0xFFE8F5E8),
                              width: 1.0,
                            ),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Page Title
                            Text(
                              'Balance Payment',
                              style: GoogleFonts.interTight(
                                fontSize: 28.0,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF1B5E20),
                                letterSpacing: -1.0,
                              ),
                            ),
                            SizedBox(height: 8.0),
                            Text(
                              'Review and complete your balance payment',
                              style: GoogleFonts.inter(
                                fontSize: 16.0,
                                color: Color(0xFF757575),
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      // Main Content Cards
                      Padding(
                        padding: EdgeInsets.fromLTRB(24.0, 24.0, 24.0, 0.0),
                        child: Column(
                          children: [
                            // Main Details
                            Container(
                              width: double.infinity,
                              child: Column(
                                children: [
                                  // Amount Card
                                  _buildInfoCard(
                                    title: 'Payment Amount',
                                    icon: Icons.payment_rounded,
                                    child: Column(
                                      children: [
                                        Text(
                                          '₱${widget.amount?.toString()}',
                                          style: GoogleFonts.interTight(
                                            fontSize: 32.0,
                                            fontWeight: FontWeight.w700,
                                            color: Color(0xFF1B5E20),
                                          ),
                                        ),
                                        SizedBox(height: 8.0),
                                        Text(
                                          'Balance payment for ${widget.type ?? 'N/A'}',
                                          style: GoogleFonts.inter(
                                            fontSize: 14.0,
                                            color: Color(0xFF757575),
                                          ),
                                        ),
                            ],
                          ),
                        ),
                        
                                  SizedBox(height: 24.0),
                                  
                                  // Recipient Details Card
                                  _buildInfoCard(
                                    title: 'Recipient Details',
                                    icon: Icons.account_balance_rounded,
                                    child: Column(
                                      children: [
                                        if (widget.deceasedName != null && widget.deceasedName!.isNotEmpty)
                                          _buildDetailRow('Deceased', widget.deceasedName!),
                                        _buildDetailRow('Bank', 'Land Bank of the Philippines'),
                                        _buildDetailRow('Account Name', 'Municipality of Baliwag'),
                                        _buildDetailRow('Account Number', '0101-2407-03'),
                                      ],
                                    ),
                                  ),
                                  
                                  SizedBox(height: 24.0),
                                  
                                  // Transaction Details Card
                                  _buildInfoCard(
                                    title: 'Transaction Details',
                                    icon: Icons.receipt_rounded,
                                    child: Column(
                                      children: [
                                        _buildDetailRow('Deceased', _getDeceasedName(contractRecordList.lastOrNull)),
                                        _buildDetailRow('Applicant', _getLatestApplicantName(contractRecordList.lastOrNull)),
                                        _buildDetailRow('Date', dateTimeFormat("yMMMd", getCurrentTimestamp)),
                                        _buildDetailRow('Currency', 'PHP'),
                                        _buildDetailRow('Type', widget.type ?? 'N/A'),
                                        _buildDetailRow('Location Type', widget.locationtype ?? 'N/A'),
                                      ],
                                    ),
                                  ),
                                  
                                  SizedBox(height: 24.0),
                                  
                                  // Payment Summary Card
                                  _buildInfoCard(
                                    title: 'Payment Summary',
                                    icon: Icons.calculate_rounded,
                                    child: Column(
                                      children: [
                                        _buildDetailRow('Current Balance', valueOrDefault<String>(
                                          contractRecordList.lastOrNull?.balance.toString(),
                                          'N/A',
                                        )),
                                        _buildDetailRow('Payment Amount', '₱${widget.amount?.toString()}'),
                                        Divider(height: 24.0, color: Color(0xFFE8F5E8)),
                                        Container(
                                          padding: EdgeInsets.all(20.0),
                                          decoration: BoxDecoration(
                                            color: Color(0xFF1B5E20),
                                            borderRadius: BorderRadius.circular(16.0),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Color(0x20000000),
                                                blurRadius: 12.0,
                                                offset: Offset(0.0, 4.0),
                                              ),
                                            ],
                                          ),
                                          child: Column(
                                            children: [
                                              Text(
                                                'Balance After Payment',
                                                style: GoogleFonts.inter(
                                                  fontSize: 16.0,
                                                  fontWeight: FontWeight.w500,
                                                  color: Colors.white70,
                                                ),
                                              ),
                                              SizedBox(height: 8.0),
                                              Text(
                                                '₱${functions.calculateBalance(widget.amount, contractRecordList.lastOrNull?.balance).toString()}',
                                                style: GoogleFonts.interTight(
                                                  fontSize: 32.0,
                                                  fontWeight: FontWeight.w700,
                                                  color: Colors.white,
                                                ),
                                              ),
                                              SizedBox(height: 8.0),
                                              Text(
                                                '',
                                                style: GoogleFonts.inter(
                                                  fontSize: 14.0,
                                                  fontWeight: FontWeight.w400,
                                                  color: Colors.white70,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  
                        SizedBox(height: 32.0),
                                  
                                  // Action Buttons
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Container(
                                          height: 56.0,
                                          child: FFButtonWidget(
                                            onPressed: () async {
                                              context.safePop();
                                            },
                                            text: 'Cancel',
                                            options: FFButtonOptions(
                                              height: 56.0,
                                              padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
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
                                      SizedBox(width: 16.0),
                                      Expanded(
                                        child: Container(
                                          height: 56.0,
                                          child: FFButtonWidget(
                                            onPressed: () async {
                                              await _processPayment(contractRecordList);
                                            },
                                            text: 'Pay Now',
                                            options: FFButtonOptions(
                                              height: 56.0,
                                              padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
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
                                    ],
                                  ),
                                ],
                                                          ),
                                                    ),
                                                  ],
                        ),
                      ),
                      
                      // Bottom padding for scroll
                      SizedBox(height: 32.0),
                    ],
                  ),
                                                ),
                                              ),
        );
      },
    );
  }

  Widget _buildSidebar() {
    return Column(
      children: [
        // Logo Section
        Container(
          padding: EdgeInsets.all(24.0),
                                                child: Row(
                                                  children: [
              Container(
                width: 40.0,
                height: 40.0,
                decoration: BoxDecoration(
                  color: Color(0xFFE8F5E8),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: Icon(
                  Icons.account_balance_wallet_rounded,
                  color: Color(0xFF1B5E20),
                  size: 24.0,
                ),
              ),
              SizedBox(width: 12.0),
                                                    Text(
                'Balance.io',
                style: GoogleFonts.interTight(
                  fontSize: 20.0,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1B5E20),
                  letterSpacing: -0.5,
                                                          ),
                                                    ),
                                                  ],
                                                ),
                                              ),
        
        Divider(height: 1.0, color: Color(0xFFE8F5E8)),
        
        // Navigation Items
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
                                                  children: [
                _buildNavItem(
                  icon: Icons.space_dashboard_rounded,
                  label: 'Dashboard',
                  isActive: false,
                ),
                _buildNavItem(
                  icon: Icons.account_balance_wallet_rounded,
                  label: 'Balance',
                  isActive: true,
                ),
                _buildNavItem(
                  icon: Icons.receipt_rounded,
                  label: 'Transactions',
                  isActive: false,
                ),
                _buildNavItem(
                  icon: Icons.settings_rounded,
                  label: 'Settings',
                  isActive: false,
                                                    ),
                                                  ],
                                                ),
                                              ),
        ),
        
        // User Profile
        Container(
          padding: EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: Color(0xFFF8F9FA),
            border: Border(
              top: BorderSide(color: Color(0xFFE8F5E8), width: 1.0),
            ),
          ),
                                                child: Row(
                                                  children: [
              Container(
                width: 40.0,
                height: 40.0,
                decoration: BoxDecoration(
                  color: Color(0xFFE8F5E8),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.person_rounded,
                  color: Color(0xFF1B5E20),
                  size: 20.0,
                ),
              ),
              SizedBox(width: 12.0),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                                                    Text(
                      'Andrew D.',
                      style: GoogleFonts.inter(
                        fontSize: 14.0,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1B5E20),
                      ),
                    ),
                    Text(
                      'admin@gmail.com',
                      style: GoogleFonts.inter(
                        fontSize: 12.0,
                        color: Color(0xFF757575),
                                                          ),
                                                    ),
                                                  ],
                                                ),
                                              ),
            ],
                                                          ),
                                                    ),
                                                  ],
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required bool isActive,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 8.0),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        decoration: BoxDecoration(
          color: isActive ? Color(0xFFE8F5E8) : Colors.transparent,
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: isActive ? Color(0xFF1B5E20) : Colors.transparent,
            width: 1.0,
          ),
        ),
                                                child: Row(
                                                  children: [
            Icon(
              icon,
              color: isActive ? Color(0xFF1B5E20) : Color(0xFF757575),
              size: 20.0,
            ),
            SizedBox(width: 12.0),
                                                    Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 14.0,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                color: isActive ? Color(0xFF1B5E20) : Color(0xFF757575),
                                                          ),
                                                    ),
                                                  ],
                                                ),
                                              ),
    );
  }

  Widget _buildInfoCard({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.0),
                                                            border: Border.all(
          color: Color(0xFFE8F5E8),
          width: 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x08000000),
            blurRadius: 8.0,
            offset: Offset(0.0, 2.0),
          ),
        ],
      ),
                                                            child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
                                                              children: [
          Row(
                                                                    children: [
              Container(
                width: 40.0,
                height: 40.0,
                decoration: BoxDecoration(
                  color: Color(0xFFE8F5E8),
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: Icon(
                  icon,
                  color: Color(0xFF1B5E20),
                  size: 20.0,
                ),
              ),
              SizedBox(width: 16.0),
              Text(
                title,
                style: GoogleFonts.inter(
                  fontSize: 18.0,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1B5E20),
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
          SizedBox(height: 20.0),
          child,
        ],
      ),
    );
  }

  String _getDeceasedName(ContractRecord? contract) {
    // First try to get the deceased name from the widget parameter
    if (widget.deceasedName != null && widget.deceasedName!.isNotEmpty) {
      print('DEBUG: Using widget.deceasedName: ${widget.deceasedName}');
      return widget.deceasedName!;
    }
    
    if (contract == null) {
      print('DEBUG: Contract is null');
      return 'N/A';
    }
    
    print('DEBUG: Contract found, checking deceased fields...');
    print('DEBUG: widget.deceasedName: ${widget.deceasedName}');
    print('DEBUG: contract.decFullName: ${contract.decFullName}');
    print('DEBUG: contract.latestDeceased: ${contract.latestDeceased}');
    
    // Try to get the latest deceased from the decFullName list (should contain "lalalal")
    if (contract.decFullName.isNotEmpty) {
      final deceasedName = contract.decFullName.last;
      print('DEBUG: Using decFullName.last: $deceasedName');
      return deceasedName;
    }
    
    // Fall back to latestDeceased field
    if (contract.latestDeceased.isNotEmpty) {
      print('DEBUG: Using latestDeceased: ${contract.latestDeceased}');
      return contract.latestDeceased;
    }
    
    print('DEBUG: No deceased name found, returning N/A');
    // Default fallback
    return 'N/A';
  }

  String _getLatestApplicantName(ContractRecord? contract) {
    if (contract == null) return 'N/A';
    
    // First try to get the latest applicant from the applicantName list
    if (contract.applicantName.isNotEmpty) {
      // Get the last (most recent) applicant from the list
      return contract.applicantName.last;
    }
    
    // Fall back to latestApplicant field
    if (contract.latestApplicant.isNotEmpty) {
      return contract.latestApplicant;
    }
    
    // Fall back to leessee
    if (contract.leessee.isNotEmpty) {
      return contract.leessee;
    }
    
    // Default fallback
    return 'N/A';
  }

  Widget _buildDetailRow(String label, String value) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.0),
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



  Future<void> _processPayment(List<ContractRecord> contractRecordList) async {
    // Show payment method selection dialog
    final paymentMethod = await _showPaymentMethodDialog();
    
    if (paymentMethod == null) {
      return; // User cancelled
    }

    if (paymentMethod == 'paymongo') {
      await _processPaymongoPayment(contractRecordList, 'PayMongo');
    }
  }

  String? _selectedPaymentMethod;

  Future<String?> _showPaymentMethodDialog() async {
    _selectedPaymentMethod = null; // Reset selection
    
    return await showDialog<String>(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return WebViewAware(
              child: AlertDialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20.0),
                ),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // PayMongo Option
                    Container(
                      width: double.infinity,
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12.0),
                          onTap: () {
                            setState(() {
                              _selectedPaymentMethod = 'paymongo';
                            });
                          },
                          child: Container(
                            padding: EdgeInsets.all(16.0),
                            decoration: BoxDecoration(
                              color: _selectedPaymentMethod == 'paymongo' 
                                  ? Color(0xFFE8F5E8) 
                                  : Color(0xFFF8F9FA),
                              borderRadius: BorderRadius.circular(12.0),
                              border: Border.all(
                                color: _selectedPaymentMethod == 'paymongo' 
                                    ? Color(0xFF1B5E20) 
                                    : Color(0xFFE8F5E8),
                                width: _selectedPaymentMethod == 'paymongo' ? 2.0 : 1.0,
                              ),
                            ),
                            child: Row(
                              children: [
                                Radio<String>(
                                  value: 'paymongo',
                                  groupValue: _selectedPaymentMethod,
                                  onChanged: (String? value) {
                                    setState(() {
                                      _selectedPaymentMethod = value;
                                    });
                                  },
                                  activeColor: Color(0xFF1B5E20),
                                ),
                                SizedBox(width: 12.0),
                                Expanded(
                                  child: Center(
                                    child: Container(
                                      width: 160.0,
                                      height: 60.0,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(12.0),
                                        border: Border.all(
                                          color: Color(0xFFE8F5E8),
                                          width: 1.0,
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Color(0x10000000),
                                            blurRadius: 8.0,
                                            offset: Offset(0.0, 4.0),
                                          ),
                                        ],
                                      ),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(12.0),
                                        child: Center(
                                          child: Image.asset(
                                            'assets/images/paymongo.png',
                                            width: 140.0,
                                            height: 50.0,
                                            fit: BoxFit.contain,
                                            alignment: Alignment.center,
                                            errorBuilder: (context, error, stackTrace) {
                                              return Container(
                                                decoration: BoxDecoration(
                                                  color: Color(0xFF1B5E20),
                                                  borderRadius: BorderRadius.circular(12.0),
                                                ),
                                                child: Icon(
                                                  Icons.account_balance_wallet_rounded,
                                                  color: Colors.white,
                                                  size: 32.0,
                                                ),
                                              );
                                            },
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 12.0),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(
                      'Cancel',
                      style: GoogleFonts.inter(
                        fontSize: 14.0,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF757575),
                      ),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: _selectedPaymentMethod != null 
                        ? () => Navigator.of(context).pop(_selectedPaymentMethod)
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF1B5E20),
                      foregroundColor: Colors.white,
                      elevation: 0.0,
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                    ),
                    child: Text(
                      'Continue',
                      style: GoogleFonts.inter(
                        fontSize: 14.0,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _processPaymongoPayment(List<ContractRecord> contractRecordList, String paymentMethodName) async {
    // Show loading dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return WebViewAware(
          child: AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.0),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 60.0,
                  height: 60.0,
                  decoration: BoxDecoration(
                    color: Color(0xFFE8F5E8),
                    shape: BoxShape.circle,
                  ),
                  child: Image.asset(
                    'assets/images/paymongo.png',
                    width: 30.0,
                    height: 30.0,
                    fit: BoxFit.contain,
                  ),
                ),
                SizedBox(height: 20.0),
                Text(
                  'Processing Payment...',
                  style: GoogleFonts.interTight(
                    fontSize: 18.0,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1B5E20),
                  ),
                ),
                SizedBox(height: 8.0),
                Text(
                  'Please wait while we process your payment',
                  style: GoogleFonts.inter(
                    fontSize: 14.0,
                    color: Color(0xFF757575),
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(height: 20.0),
                CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF1B5E20)),
                ),
              ],
            ),
          ),
        );
      },
    );

    try {
      // Test PayMongo API connection first
      print('Testing PayMongo API with amount: ${widget.amount}');
      
      // Process PayMongo payment
      final paymentResult = await _processPaymongoApiPayment();
      
      // Close loading dialog
      Navigator.of(context).pop();
      
      print('PayMongo Result: $paymentResult');
      
      if (paymentResult['success'] == true) {
        _model.paymentId = paymentResult['paymentId'];
        
        // Show PayMongo checkout page
        if (paymentResult['checkoutUrl'] != null) {
          print('PayMongo Checkout URL: ${paymentResult['checkoutUrl']}');
          await _showPaymongoCheckoutPage(paymentResult['checkoutUrl'], contractRecordList, paymentMethodName);
        } else {
          await _completePayment(contractRecordList, paymentMethodName);
        }
      } else {
        await _showPaymongoErrorDialog(paymentResult['error'] ?? 'Payment failed');
      }
    } catch (e) {
      // Close loading dialog
      Navigator.of(context).pop();
      
      print('PayMongo Exception: $e');
      
      // Show error dialog
      await _showPaymongoErrorDialog('Network error: ${e.toString()}');
    }
  }

  Future<void> _completePayment(List<ContractRecord> contractRecordList, String paymentMethod) async {
      // Calculate balance information
      int currentBalance = contractRecordList.lastOrNull?.balance ?? 0;
      int balanceBeforePayment = currentBalance;
      int balanceAfterPayment = functions.calculateBalance(widget.amount, currentBalance) ?? 0;
      
      // Get deceased name - prioritize widget parameter, then contract's decFullName.last
      String deceasedName = widget.deceasedName ?? 
                           (contractRecordList.lastOrNull?.decFullName.isNotEmpty == true 
                            ? contractRecordList.lastOrNull!.decFullName.last 
                            : contractRecordList.lastOrNull?.latestDeceased ?? '');
      
      // Debug logging
      print('DEBUG PAYMENT COMPLETION:');
      print('widget.deceasedName: ${widget.deceasedName}');
      print('contract.latestDeceased: ${contractRecordList.lastOrNull?.latestDeceased}');
      print('contract.decFullName: ${contractRecordList.lastOrNull?.decFullName}');
      print('contract.decFullName.last: ${contractRecordList.lastOrNull?.decFullName.isNotEmpty == true ? contractRecordList.lastOrNull!.decFullName.last : 'empty'}');
      print('final deceasedName: $deceasedName');
      
      // Get applicant name from contract
      String applicantName = _getLatestApplicantName(contractRecordList.lastOrNull);
      
      print('final applicantName: $applicantName');
      
      // Prepare transaction doc and use its reference ID as the transaction ID
      final transactionDocRef = TransactionsRecord.collection.doc();
      final String transactionId = transactionDocRef.id;
      
      // Create transaction record
      print('DEBUG: Creating transaction record with deceased: "$deceasedName" and applicant: "$applicantName"');
      
      await transactionDocRef.set(
                                                                            createTransactionsRecordData(
          uID: currentUserReference?.id,
          transactionDate: getCurrentTimestamp,
          status: 'Success Payment',
          street: contractRecordList.lastOrNull?.street,
          loc: contractRecordList.lastOrNull?.location,
        paymentMethod: paymentMethod,
          contractId: contractRecordList.lastOrNull?.reference.id,
          name: valueOrDefault(currentUserDocument?.fullname, ''),
          type: widget.locationtype,
          email: currentUserEmail,
          amount: widget.amount,
          loctype: widget.type,
          tId: transactionId,
          paymenttype: 'Balance Payment',
          balanceBeforePayment: balanceBeforePayment,
          balanceAfterPayment: balanceAfterPayment,
          deceased: deceasedName,
          applicant: applicantName,
        ),
      );
      
      print('DEBUG: Transaction record created successfully');

      // Update contract record with balance
      await contractRecordList.lastOrNull!.reference.update(
                                                                            createContractRecordData(
                                                                      balance: functions.calculateBalance(
            widget.amount,
            contractRecordList.lastOrNull?.balance,
          ),
        ),
      );

      // Send success email
      bool emailSent = false;
      String emailError = '';
      
      try {
        final functions = FirebaseFunctions.instance;
        
        // Debug: Print the data being sent
        print('=========================================');
        print('SENDING BALANCE PAYMENT EMAIL');
        print('=========================================');
        print('toEmail: ${currentUserEmail}');
        print('fullName: ${valueOrDefault(currentUserDocument?.fullname, '')}');
        print('amount: ${widget.amount}');
        print('transactionId: ${_model.paymentId?.isNotEmpty == true ? _model.paymentId : transactionId}');
        print('paymentMethod: $paymentMethod');
        print('deceased: $deceasedName');
        print('applicant: $applicantName');
        print('balanceBeforePayment: $balanceBeforePayment');
        print('balanceAfterPayment: $balanceAfterPayment');
        print('transactionDate: ${dateTimeFormat("yMMMd 'at' h:mm a", getCurrentTimestamp)}');
        print('=========================================');
        
        final result = await functions.httpsCallable('sendPaymentSuccessEmail').call({
          'toEmail': currentUserEmail,
          'fullName': valueOrDefault(currentUserDocument?.fullname, ''),
          'amount': widget.amount,
          'transactionId': _model.paymentId?.isNotEmpty == true ? _model.paymentId : transactionId,
          'paymentMethod': paymentMethod,
          'balanceBeforePayment': balanceBeforePayment,
          'balanceAfterPayment': balanceAfterPayment,
          'transactionDate': dateTimeFormat("yMMMd 'at' h:mm a", getCurrentTimestamp),
          'deceased': deceasedName,
          'applicant': applicantName,
        });
        
        emailSent = true;
        print('=========================================');
        print('EMAIL SENT SUCCESSFULLY!');
        print('Result: ${result.data}');
        print('=========================================');
      } catch (e, stackTrace) {
        // Non-blocking; just log but with more detail
        emailError = e.toString();
        print('=========================================');
        print('EMAIL SEND FAILED!');
        print('Error: $e');
        print('Stack trace: $stackTrace');
        print('Error type: ${e.runtimeType}');
        print('=========================================');
        
        // Show error dialog to user so they know email failed
        if (mounted) {
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                title: Row(
                  children: [
                    Icon(Icons.warning_amber_rounded, color: Colors.orange, size: 24.0),
                    SizedBox(width: 12.0),
                    Text('Email Warning'),
                  ],
                ),
                content: Text(
                  'Payment was successful, but the email notification could not be sent.\n\nError: ${e.toString()}',
                  style: GoogleFonts.inter(fontSize: 14.0),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text('OK'),
                  ),
                ],
              );
            },
          );
        }
      }

      // Show success dialog
                                                                    await showDialog(
        context: context,
        builder: (alertDialogContext) {
                                                                        return WebViewAware(
            child: AlertDialog(
              title: Row(
                children: [
                  Icon(Icons.check_circle, color: Color(0xFF1B5E20), size: 24.0),
                  SizedBox(width: 12.0),
                  Text('Payment Success'),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Your balance payment has been processed successfully!'),
                  if (emailSent) ...[
                    SizedBox(height: 12.0),
                    Row(
                      children: [
                        Icon(Icons.email, color: Color(0xFF1B5E20), size: 16.0),
                        SizedBox(width: 8.0),
                        Expanded(
                          child: Text(
                            'Confirmation email sent to ${currentUserEmail}',
                            style: GoogleFonts.inter(fontSize: 12.0, color: Colors.grey[600]),
                          ),
                        ),
                      ],
                    ),
                  ],
                  if (!emailSent && emailError.isNotEmpty) ...[
                    SizedBox(height: 12.0),
                    Row(
                      children: [
                        Icon(Icons.warning_amber_rounded, color: Colors.orange, size: 16.0),
                        SizedBox(width: 8.0),
                        Expanded(
                          child: Text(
                            'Email notification could not be sent',
                            style: GoogleFonts.inter(fontSize: 12.0, color: Colors.orange),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
                                                                            actions: [
                                                                              TextButton(
                                                                                onPressed: () => Navigator.pop(alertDialogContext),
                  child: Text('Continue'),
                                                                              ),
                                                                            ],
                                                                          ),
                                                                        );
                                                                      },
                                                                    );

    // Navigate to receipt with balance information
    final contract = contractRecordList.lastOrNull;
    final receiptDeceasedName = _getDeceasedName(contract);
    final receiptApplicantName = _getLatestApplicantName(contract);
    
    print('DEBUG RECEIPT: receiptDeceasedName = $receiptDeceasedName');
    print('DEBUG RECEIPT: receiptApplicantName = $receiptApplicantName');
    print('DEBUG RECEIPT: contract.latestDeceased = ${contract?.latestDeceased}');
    print('DEBUG RECEIPT: contract.decFullName = ${contract?.decFullName}');
    print('DEBUG RECEIPT: widget.deceasedName = ${widget.deceasedName}');
    print('DEBUG RECEIPT: _getDeceasedName result = ${_getDeceasedName(contract)}');
    
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ReceipttWidget(
          amount: widget.amount?.toString(),
          balanceBeforePayment: balanceBeforePayment.toString(),
          balanceAfterPayment: balanceAfterPayment.toString(),
          paymentMethod: paymentMethod,
          deceased: receiptDeceasedName,
          applicant: receiptApplicantName,
          newExpirationDate: null, // No expiration date change for balance payments
          transactionId: transactionId,
        ),
      ),
    );
  }

  Future<Map<String, dynamic>> _processPaymongoApiPayment() async {
    try {
      // Validate amount
      if (widget.amount == null || widget.amount! <= 0) {
        return {
          'success': false,
          'error': 'Invalid payment amount',
        };
      }

      print('Starting PayMongo checkout session for amount: ${widget.amount}');

      // Create checkout session with proper PayMongo format
      final requestBody = {
        "data": {
          "attributes": {
            "billing": {
              "name": valueOrDefault(currentUserDocument?.fullname, 'User'),
              "email": currentUserEmail ?? 'user@example.com',
              "phone": currentPhoneNumber ?? '09123456789',
            },
            "line_items": [
              {
                "currency": "PHP",
                "amount": (widget.amount! * 100).toInt(), // Convert to centavos
                "name": "Balance Payment - ${widget.type ?? 'N/A'}",
                "quantity": 1,
                "description": "Balance payment for ${widget.type ?? 'N/A'} contract"
              }
            ],
            "payment_method_types": ["gcash", "card", "paymaya", "grab_pay"],
            "success_url": "https://yourapp.com/success",
            "cancel_url": "https://yourapp.com/cancel",
            "description": "Balance Payment - ${widget.type ?? 'N/A'}"
          }
        }
      };

      print('Creating Checkout Session: ${jsonEncode(requestBody)}');

      final response = await http.post(
        Uri.parse('$_paymongoBaseUrl/checkout_sessions'),
        headers: {
          'Authorization': 'Basic ${base64Encode(utf8.encode('$_paymongoSecretKey:'))}',
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode(requestBody),
      );

      print('Checkout Session Response Status: ${response.statusCode}');
      print('Checkout Session Response Body: ${response.body}');

      if (response.statusCode == 201 || response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        
        if (responseData['errors'] != null && responseData['errors'].isNotEmpty) {
          final firstError = responseData['errors'][0];
          print('PayMongo Error: ${firstError}');
          return {
            'success': false,
            'error': firstError['detail'] ?? 'Checkout session creation failed',
          };
        }

        // Check if data exists
        if (responseData['data'] == null) {
          print('PayMongo Response missing data field: ${responseData}');
          return {
            'success': false,
            'error': 'Invalid response from PayMongo API - missing data field',
          };
        }

        // Check if checkout_url exists
        if (responseData['data']['attributes'] == null || 
            responseData['data']['attributes']['checkout_url'] == null) {
          print('PayMongo Response missing checkout_url: ${responseData}');
          return {
            'success': false,
            'error': 'Invalid response from PayMongo API - missing checkout_url',
          };
        }

        final checkoutUrl = responseData['data']['attributes']['checkout_url'];
        final checkoutId = responseData['data']['id'];
        
        print('Checkout Session created successfully: $checkoutId');
        print('Checkout URL: $checkoutUrl');

        // For demo purposes, simulate successful payment
        // In a real implementation, you would open the checkout_url in a webview
        // or redirect the user to complete the payment
        await Future.delayed(Duration(seconds: 2));

        return {
          'success': true,
          'paymentId': 'paymongo_checkout_${checkoutId}_${DateTime.now().millisecondsSinceEpoch}',
          'checkoutId': checkoutId,
          'checkoutUrl': checkoutUrl,
        };
      } else {
        String errorMessage = 'Failed to create checkout session: ${response.statusCode}';
        try {
          final errorData = jsonDecode(response.body);
          if (errorData['errors'] != null && errorData['errors'].isNotEmpty) {
            final firstError = errorData['errors'][0];
            errorMessage = firstError['detail'] ?? errorMessage;
            print('PayMongo API Error: $errorMessage');
          }
        } catch (e) {
          print('Error parsing PayMongo response: $e');
        }
        
        return {
          'success': false,
          'error': errorMessage,
        };
      }
    } catch (e) {
      print('PayMongo Exception: $e');
      return {
        'success': false,
        'error': 'PayMongo API error: ${e.toString()}',
      };
    }
  }



  Future<void> _showPaymongoCheckoutPage(String checkoutUrl, List<ContractRecord> contractRecordList, String paymentMethodName) async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return WebViewAware(
          child: Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.0),
            ),
            child: Container(
              width: MediaQuery.of(context).size.width * 0.95,
              height: MediaQuery.of(context).size.height * 0.85,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.0),
                color: Colors.white,
              ),
              child: Column(
                children: [
                  // Header
                  Container(
                    padding: EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      color: Color(0xFF1B5E20),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20.0),
                        topRight: Radius.circular(20.0),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(8.0),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          child: Image.asset(
                            'assets/images/paymongo.png',
                            width: 24.0,
                            height: 24.0,
                            fit: BoxFit.contain,
                          ),
                        ),
                        SizedBox(width: 12.0),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'PayMongo Checkout',
                                style: GoogleFonts.interTight(
                                  fontSize: 18.0,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                'Complete your payment securely',
                                style: GoogleFonts.inter(
                                  fontSize: 12.0,
                                  color: Colors.white70,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                            _showPaymongoErrorDialog('Payment cancelled by user');
                          },
                          icon: Icon(
                            Icons.close_rounded,
                            color: Colors.white,
                            size: 24.0,
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  // WebView
                  Expanded(
                    child: WebViewX(
                      initialContent: checkoutUrl,
                      initialSourceType: SourceType.url,
                      onWebViewCreated: (controller) {
                        print('PayMongo WebView created');
                      },
                      onPageFinished: (content) {
                        print('PayMongo page loaded: $content');
                      },
                      onPageStarted: (url) {
                        print('PayMongo page started: $url');
                        
                        // Check for success/cancel URLs
                        if (url.contains('success') || url.contains('yourapp.com/success')) {
                          Navigator.of(context).pop();
                          _completePayment(contractRecordList, paymentMethodName);
                        } else if (url.contains('cancel') || url.contains('yourapp.com/cancel')) {
                          Navigator.of(context).pop();
                          _showPaymongoErrorDialog('Payment cancelled');
                        }
                      },
                      width: double.infinity,
                      height: double.infinity,
                    ),
                  ),
                  
                  // Footer
                  Container(
                    padding: EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      color: Color(0xFFF8F9FA),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(20.0),
                        bottomRight: Radius.circular(20.0),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.security_rounded,
                          color: Color(0xFF1B5E20),
                          size: 16.0,
                        ),
                        SizedBox(width: 8.0),
                        Text(
                          'Secured by PayMongo',
                          style: GoogleFonts.inter(
                            fontSize: 12.0,
                            color: Color(0xFF757575),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Spacer(),
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                            _showPaymongoErrorDialog('Payment cancelled by user');
                          },
                          child: Text(
                            'Cancel Payment',
                            style: GoogleFonts.inter(
                              fontSize: 14.0,
                              color: Color(0xFFD32F2F),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _showPaymongoErrorDialog(String errorMessage) async {
    await showDialog(
      context: context,
      builder: (BuildContext context) {
        return WebViewAware(
          child: AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.0),
            ),
            title: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8.0),
                  decoration: BoxDecoration(
                    color: Color(0xFFE8F5E8),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: Image.asset(
                    'assets/images/paymongo.png',
                    width: 20.0,
                    height: 20.0,
                    fit: BoxFit.contain,
                  ),
                ),
                SizedBox(width: 12.0),
                Text(
                  'PayMongo Payment Error',
                  style: GoogleFonts.interTight(
                    fontSize: 18.0,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFFD32F2F),
                  ),
                ),
              ],
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Payment processing failed',
                  style: GoogleFonts.inter(
                    fontSize: 16.0,
                    color: Color(0xFF424242),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 8.0),
                Text(
                  errorMessage,
                  style: GoogleFonts.inter(
                    fontSize: 14.0,
                    color: Color(0xFF757575),
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(
                  'Try Again',
                  style: GoogleFonts.inter(
                    fontSize: 14.0,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1B5E20),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _testEmail() async {
    try {
      print('Testing email function...');
      final functions = FirebaseFunctions.instance;
      
      final result = await functions.httpsCallable('testEmail').call({});
      
      print('Test email result: ${result.data}');
      
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text('Test Email Result'),
            content: Text('Result: ${result.data}'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text('OK'),
              ),
            ],
          );
        },
      );
    } catch (e) {
      print('Test email failed: $e');
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text('Test Email Failed'),
            content: Text('Error: $e'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text('OK'),
              ),
            ],
          );
        },
      );
    }
  }
}
