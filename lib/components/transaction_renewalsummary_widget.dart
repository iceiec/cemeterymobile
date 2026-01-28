import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'transaction_renewalsummary_model.dart';
export 'transaction_renewalsummary_model.dart';

class TransactionRenewalsummaryWidget extends StatefulWidget {
  const TransactionRenewalsummaryWidget({
    super.key,
    required this.amount,
    required this.years,
    required this.contractID,
    this.selectedExpirationDate,
    this.payerName,
    this.totalContractValue,
  });

  final int? amount;
  final int? years;
  final int? contractID;
  final DateTime? selectedExpirationDate;
  final String? payerName;
  final int? totalContractValue;

  @override
  State<TransactionRenewalsummaryWidget> createState() =>
      _TransactionRenewalsummaryWidgetState();
}

class _TransactionRenewalsummaryWidgetState
    extends State<TransactionRenewalsummaryWidget> {
  late TransactionRenewalsummaryModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TransactionRenewalsummaryModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional(0.0, 0.0),
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: StreamBuilder<List<ContractRecord>>(
          stream: queryContractRecord(
            queryBuilder: (contractRecord) => contractRecord.where(
              'contractID',
              isEqualTo: widget.contractID,
            ),
          ),
          builder: (context, snapshot) {
            // Customize what your widget looks like when it's loading.
            if (!snapshot.hasData) {
              return Center(
                child: Container(
                  padding: EdgeInsets.all(32.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24.0),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x15000000),
                        blurRadius: 24.0,
                        offset: Offset(0.0, 12.0),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: EdgeInsets.all(20.0),
                        decoration: BoxDecoration(
                          color: Color(0xFFE8F5E8),
                          borderRadius: BorderRadius.circular(20.0),
                        ),
                        child: Icon(
                          Icons.refresh_rounded,
                          size: 48.0,
                          color: Color(0xFF1B5E20),
                        ),
                      ),
                      SizedBox(height: 24.0),
                      Text(
                        'Loading Summary...',
                        style: GoogleFonts.interTight(
                          fontSize: 20.0,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1B5E20),
                        ),
                      ),
                      SizedBox(height: 8.0),
                      Text(
                        'Please wait while we fetch transaction details',
                        style: GoogleFonts.inter(
                          fontSize: 14.0,
                          color: Color(0xFF757575),
                          fontWeight: FontWeight.w400,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              );
            }
            List<ContractRecord> cardTable6ContractRecordList = snapshot.data!;

            return Container(
              width: double.infinity,
              constraints: BoxConstraints(
                maxWidth: 800.0,
                maxHeight: MediaQuery.of(context).size.height * 0.9,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    blurRadius: 20.0,
                    color: Color(0x20000000),
                    offset: Offset(0.0, 8.0),
                  )
                ],
                borderRadius: BorderRadius.circular(20.0),
                border: Border.all(
                  color: Color(0xFFE8F5E8),
                  width: 1.0,
                ),
              ),
              child: Padding(
                padding: EdgeInsets.all(20.0),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header Section
                      Container(
                        width: double.infinity,
                        margin: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 24.0),
                        child: Row(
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
                            Expanded(
                              child: Text(
                                'Transaction Summary',
                                style: GoogleFonts.interTight(
                                  fontSize: 24.0,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF1B5E20),
                                  letterSpacing: -0.5,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      // User Information and Payment Details Container
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Color(0xFFF8F9FA),
                          borderRadius: BorderRadius.circular(16.0),
                          border: Border.all(
                            color: Color(0xFFE8F5E8),
                            width: 1.0,
                          ),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(24.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // User Information Card
                              Container(
                                width: double.infinity,
                                margin: EdgeInsets.only(bottom: 20.0),
                                padding: EdgeInsets.all(20.0),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(16.0),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Color(0x10000000),
                                      blurRadius: 8.0,
                                      offset: Offset(0.0, 4.0),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Name Row
                                    Container(
                                      margin: EdgeInsets.only(bottom: 16.0),
                                      child: Row(
                                        children: [
                                          Container(
                                            padding: EdgeInsets.all(8.0),
                                            decoration: BoxDecoration(
                                              color: Color(0xFFE8F5E8),
                                              borderRadius: BorderRadius.circular(8.0),
                                            ),
                                            child: Icon(
                                              Icons.person_rounded,
                                              size: 16.0,
                                              color: Color(0xFF1B5E20),
                                            ),
                                          ),
                                          SizedBox(width: 12.0),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Name',
                                                  style: GoogleFonts.inter(
                                                    fontSize: 12.0,
                                                    color: Color(0xFF757575),
                                                    fontWeight: FontWeight.w500,
                                                    letterSpacing: 0.5,
                                                  ),
                                                ),
                                                SizedBox(height: 4.0),
                                                AuthUserStreamWidget(
                                                  builder: (context) => Text(
                                                    currentUserDisplayName,
                                                    style: GoogleFonts.inter(
                                                      fontSize: 16.0,
                                                      fontWeight: FontWeight.w600,
                                                      color: Color(0xFF1B5E20),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    
                                    // Contract Details Row
                                    Container(
                                      margin: EdgeInsets.only(bottom: 0.0),
                                      child: Row(
                                        children: [
                                          Container(
                                            padding: EdgeInsets.all(8.0),
                                            decoration: BoxDecoration(
                                              color: Color(0xFFE8F5E8),
                                              borderRadius: BorderRadius.circular(8.0),
                                            ),
                                            child: Icon(
                                              Icons.description_rounded,
                                              size: 16.0,
                                              color: Color(0xFF1B5E20),
                                            ),
                                          ),
                                          SizedBox(width: 12.0),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Contract Details',
                                                  style: GoogleFonts.inter(
                                                    fontSize: 12.0,
                                                    color: Color(0xFF757575),
                                                    fontWeight: FontWeight.w500,
                                                    letterSpacing: 0.5,
                                                  ),
                                                ),
                                                SizedBox(height: 4.0),
                                                Row(
                                                  children: [
                                                    Text(
                                                      'Pay for ',
                                                      style: GoogleFonts.inter(
                                                        fontSize: 16.0,
                                                        fontWeight: FontWeight.w500,
                                                        color: Color(0xFF424242),
                                                      ),
                                                    ),
                                                    if (cardTable6ContractRecordList.lastOrNull?.type == 'nitche')
                                                      Text(
                                                        'Nitche #: ',
                                                        style: GoogleFonts.inter(
                                                          fontSize: 16.0,
                                                          fontWeight: FontWeight.w500,
                                                          color: Color(0xFF424242),
                                                        ),
                                                      ),
                                                    Text(
                                                      valueOrDefault<String>(
                                                        cardTable6ContractRecordList.lastOrNull?.location,
                                                        'N/A',
                                                      ),
                                                      style: GoogleFonts.inter(
                                                        fontSize: 16.0,
                                                        fontWeight: FontWeight.w600,
                                                        color: Color(0xFF1B5E20),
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
                                  ],
                                ),
                              ),
                              
                              // Payment Details Card
                              Container(
                                width: double.infinity,
                                margin: EdgeInsets.only(bottom: 20.0),
                                padding: EdgeInsets.all(20.0),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(16.0),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Color(0x10000000),
                                      blurRadius: 8.0,
                                      offset: Offset(0.0, 4.0),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Payment For Row
                                    Container(
                                      margin: EdgeInsets.only(bottom: 16.0),
                                      child: Row(
                                        children: [
                                          Container(
                                            padding: EdgeInsets.all(8.0),
                                            decoration: BoxDecoration(
                                              color: Color(0xFFE8F5E8),
                                              borderRadius: BorderRadius.circular(8.0),
                                            ),
                                            child: Icon(
                                              Icons.payment_rounded,
                                              size: 16.0,
                                              color: Color(0xFF1B5E20),
                                            ),
                                          ),
                                          SizedBox(width: 12.0),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Payment For',
                                                  style: GoogleFonts.inter(
                                                    fontSize: 12.0,
                                                    color: Color(0xFF757575),
                                                    fontWeight: FontWeight.w500,
                                                    letterSpacing: 0.5,
                                                  ),
                                                ),
                                                SizedBox(height: 4.0),
                                                Text(
                                                  'Renewal of Contract',
                                                  style: GoogleFonts.inter(
                                                    fontSize: 16.0,
                                                    fontWeight: FontWeight.w600,
                                                    color: Color(0xFF1B5E20),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    
                                    // Downpayment Row
                                    Container(
                                      margin: EdgeInsets.only(bottom: 16.0),
                                      child: Row(
                                        children: [
                                          Container(
                                            padding: EdgeInsets.all(8.0),
                                            decoration: BoxDecoration(
                                              color: Color(0xFFE8F5E8),
                                              borderRadius: BorderRadius.circular(8.0),
                                            ),
                                            child: Icon(
                                              Icons.attach_money_rounded,
                                              size: 16.0,
                                              color: Color(0xFF1B5E20),
                                            ),
                                          ),
                                          SizedBox(width: 12.0),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Renewal Fee',
                                                  style: GoogleFonts.inter(
                                                    fontSize: 12.0,
                                                    color: Color(0xFF757575),
                                                    fontWeight: FontWeight.w500,
                                                    letterSpacing: 0.5,
                                                  ),
                                                ),
                                                SizedBox(height: 4.0),
                                                Text(
                                                  valueOrDefault<String>(
                                                    '₱${widget.amount?.toString() ?? 'n/a'}',
                                                    '₱n/a',
                                                  ),
                                                  style: GoogleFonts.inter(
                                                    fontSize: 16.0,
                                                    fontWeight: FontWeight.w600,
                                                    color: Color(0xFF1B5E20),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    
                                    // Total Balance Row
                                    Container(
                                      margin: EdgeInsets.only(bottom: 16.0),
                                      child: Row(
                                        children: [
                                          Container(
                                            padding: EdgeInsets.all(8.0),
                                            decoration: BoxDecoration(
                                              color: Color(0xFFE8F5E8),
                                              borderRadius: BorderRadius.circular(8.0),
                                            ),
                                            child: Icon(
                                              Icons.calculate_rounded,
                                              size: 16.0,
                                              color: Color(0xFF1B5E20),
                                            ),
                                          ),
                                          SizedBox(width: 12.0),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Total Contract Value',
                                                  style: GoogleFonts.inter(
                                                    fontSize: 12.0,
                                                    color: Color(0xFF757575),
                                                    fontWeight: FontWeight.w500,
                                                    letterSpacing: 0.5,
                                                  ),
                                                ),
                                                SizedBox(height: 4.0),
                                                Text(
                                                  valueOrDefault<String>(
                                                    '${widget.years?.toString() ?? 'n/a'}yrs: ₱${widget.totalContractValue?.toString() ?? 'n/a'}',
                                                    'n/a',
                                                  ),
                                                  style: GoogleFonts.inter(
                                                    fontSize: 16.0,
                                                    fontWeight: FontWeight.w600,
                                                    color: Color(0xFF1B5E20),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              
                              // Expiration Date Row
                              Container(
                                width: double.infinity,
                                margin: EdgeInsets.only(bottom: 20.0),
                                child: Row(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.all(8.0),
                                      decoration: BoxDecoration(
                                        color: Color(0xFFE8F5E8),
                                        borderRadius: BorderRadius.circular(8.0),
                                      ),
                                      child: Icon(
                                        Icons.calendar_today_rounded,
                                        size: 16.0,
                                        color: Color(0xFF1B5E20),
                                      ),
                                    ),
                                    SizedBox(width: 12.0),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'New Expiration Date',
                                            style: GoogleFonts.inter(
                                              fontSize: 12.0,
                                              color: Color(0xFF757575),
                                              fontWeight: FontWeight.w500,
                                              letterSpacing: 0.5,
                                            ),
                                          ),
                                          SizedBox(height: 4.0),
                                          Text(
                                            valueOrDefault<String>(
                                              widget.selectedExpirationDate != null
                                                ? dateTimeFormat("yMMMd", widget.selectedExpirationDate!)
                                                : dateTimeFormat("yMMMd", functions.newExpiration(widget.years)),
                                              'n/a',
                                            ),
                                            style: GoogleFonts.inter(
                                              fontSize: 16.0,
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFF1B5E20),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              
                              // Date and Time Row
                              Container(
                                width: double.infinity,
                                margin: EdgeInsets.only(bottom: 20.0),
                                child: Row(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.all(8.0),
                                      decoration: BoxDecoration(
                                        color: Color(0xFFE8F5E8),
                                        borderRadius: BorderRadius.circular(8.0),
                                      ),
                                      child: Icon(
                                        Icons.date_range_rounded,
                                        size: 16.0,
                                        color: Color(0xFF1B5E20),
                                      ),
                                    ),
                                    SizedBox(width: 12.0),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Date',
                                            style: GoogleFonts.inter(
                                              fontSize: 12.0,
                                              color: Color(0xFF757575),
                                              fontWeight: FontWeight.w500,
                                              letterSpacing: 0.5,
                                            ),
                                          ),
                                          SizedBox(height: 4.0),
                                          Text(
                                            dateTimeFormat(
                                              "yMMMd", getCurrentTimestamp),
                                            style: GoogleFonts.inter(
                                              fontSize: 16.0,
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFF1B5E20),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              
                              Container(
                                width: double.infinity,
                                margin: EdgeInsets.only(bottom: 20.0),
                                child: Row(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.all(8.0),
                                      decoration: BoxDecoration(
                                        color: Color(0xFFE8F5E8),
                                        borderRadius: BorderRadius.circular(8.0),
                                      ),
                                      child: Icon(
                                        Icons.access_time_rounded,
                                        size: 16.0,
                                        color: Color(0xFF1B5E20),
                                      ),
                                    ),
                                    SizedBox(width: 12.0),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Time',
                                            style: GoogleFonts.inter(
                                              fontSize: 12.0,
                                              color: Color(0xFF757575),
                                              fontWeight: FontWeight.w500,
                                              letterSpacing: 0.5,
                                            ),
                                          ),
                                          SizedBox(height: 4.0),
                                          Text(
                                            dateTimeFormat(
                                              "jm", getCurrentTimestamp),
                                            style: GoogleFonts.inter(
                                              fontSize: 16.0,
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFF1B5E20),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      
                      // Terms and Conditions Section
                      Container(
                        width: double.infinity,
                        margin: EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 20.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Section Header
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
                                    Icons.description_rounded,
                                    size: 24.0,
                                    color: Color(0xFF1B5E20),
                                  ),
                                ),
                                SizedBox(width: 16.0),
                                Text(
                                  'Terms and Conditions',
                                  style: GoogleFonts.interTight(
                                    fontSize: 24.0,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF1B5E20),
                                    letterSpacing: -0.5,
                                  ),
                                ),
                              ],
                            ),
                            
                            SizedBox(height: 16.0),
                            
                            // Terms Content
                            Container(
                              width: double.infinity,
                              padding: EdgeInsets.all(16.0),
                              decoration: BoxDecoration(
                                color: Color(0xFFF8F9FA),
                                borderRadius: BorderRadius.circular(16.0),
                                border: Border.all(color: Color(0xFFE8F5E8), width: 1.0),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildTermItem(
                                    Icons.info_rounded,
                                    'By clicking the Proceed button below, this page will redirect to the payment gateway.',
                                  ),
                                  SizedBox(height: 12.0),
                                  _buildTermItem(
                                    Icons.security_rounded,
                                    'All transactions are protected and treated confidential.',
                                  ),
                                  SizedBox(height: 16.0),
                                  _buildTermItem(
                                    Icons.warning_amber_rounded,
                                    'Please do not reload the page to prevent unexpected result.',
                                  ),
                                  SizedBox(height: 16.0),
                                  Divider(color: Color(0xFFE8F5E8), height: 1.0),
                                  SizedBox(height: 16.0),
                                  Text(
                                    'The Baliwag Municipality Terms constitutes a contract between you and the Baliwag Municipality. Please read them carefully. You may either accept or decline the Terms and Conditions of Use as indicated in the link, but to make payment using the Services, you must accept the Terms and Conditions of Use by clicking \'I Agree\'.',
                                    style: GoogleFonts.inter(
                                      fontSize: 14.0,
                                      color: Color(0xFF424242),
                                      fontWeight: FontWeight.w400,
                                      height: 1.5,
                                    ),
                                    textAlign: TextAlign.justify,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      // Checkbox and Buttons Section
                      Container(
                        width: double.infinity,
                        margin: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 20.0),
                        child: Column(
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Theme(
                                  data: ThemeData(
                                    checkboxTheme: CheckboxThemeData(
                                      visualDensity: VisualDensity.compact,
                                      materialTapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(4.0),
                                      ),
                                    ),
                                    unselectedWidgetColor: Color(0xFFE8F5E8),
                                  ),
                                  child: Checkbox(
                                    value: _model.checkboxValue ??= false,
                                    onChanged: (newValue) async {
                                      safeSetState(() =>
                                          _model.checkboxValue = newValue!);
                                    },
                                    side: BorderSide(
                                      width: 2,
                                      color: (_model.checkboxValue == true) 
                                          ? Color(0xFF1B5E20) 
                                          : ((_model.hasAttemptedProceed == true) 
                                              ? Color(0xFFD32F2F) 
                                              : Color(0xFFE8F5E8)),
                                    ),
                                    activeColor: Color(0xFF1B5E20),
                                    checkColor: Colors.white,
                                  ),
                                ),
                                SizedBox(width: 12.0),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'I agree to the Terms and Conditions',
                                        style: GoogleFonts.inter(
                                          fontSize: 16.0,
                                          color: (_model.checkboxValue == true) 
                                              ? Color(0xFF1B5E20) 
                                              : ((_model.hasAttemptedProceed == true) 
                                                  ? Color(0xFFD32F2F) 
                                                  : Color(0xFF1B5E20)),
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      if (_model.checkboxValue != true && _model.hasAttemptedProceed == true) ...[
                                        SizedBox(height: 4.0),
                                        Text(
                                          'You must agree to Terms and Conditions',
                                          style: GoogleFonts.inter(
                                            fontSize: 12.0,
                                            color: Color(0xFFD32F2F),
                                            fontWeight: FontWeight.w400,
                                            fontStyle: FontStyle.italic,
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            
                            SizedBox(height: 24.0),
                            
                            Divider(
                              thickness: 2.0,
                              color: Color(0xFFE8F5E8),
                            ),
                            
                            SizedBox(height: 24.0),
                            
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Container(
                                  width: 120.0,
                                  height: 45.0,
                                  child: FFButtonWidget(
                                    onPressed: () async {
                                      // Check if terms and conditions is accepted
                                      if (_model.checkboxValue != true) {
                                        // Mark that user has attempted to proceed without checking
                                        safeSetState(() => _model.hasAttemptedProceed = true);
                                        return;
                                      }
                                      
                                      var confirmDialogResponse =
                                          await showDialog<bool>(
                                                context: context,
                                                builder: (alertDialogContext) {
                                                  return WebViewAware(
                                                    child: AlertDialog(
                                                      title: Text('Payment'),
                                                      content: Text(
                                                          'Are you sure you want to proceed to transaction? '),
                                                      actions: [
                                                        TextButton(
                                                          onPressed: () =>
                                                              Navigator.pop(
                                                                  alertDialogContext,
                                                                  false),
                                                          child: Text('Cancel'),
                                                        ),
                                                        TextButton(
                                                          onPressed: () =>
                                                              Navigator.pop(
                                                                  alertDialogContext,
                                                                  true),
                                                          child:
                                                              Text('Confirm'),
                                                        ),
                                                      ],
                                                    ),
                                                  );
                                                },
                                              ) ??
                                              false;
                                      if (confirmDialogResponse) {
                                        context.pushNamed(
                                          TransactiondetailsrenewWidget
                                              .routeName,
                                          queryParameters: {
                                            'amount': serializeParam(
                                              widget.amount,
                                              ParamType.int,
                                            ),
                                            'contractid': serializeParam(
                                              widget.contractID,
                                              ParamType.int,
                                            ),
                                            'years': serializeParam(
                                              widget.years,
                                              ParamType.int,
                                            ),
                                            'type': serializeParam(
                                              'renewal',
                                              ParamType.String,
                                            ),
                                            'newExpirationDate': serializeParam(
                                              widget.selectedExpirationDate ?? 
                                              functions.newExpiration(widget.years),
                                              ParamType.DateTime,
                                            ),
                                            'balance': serializeParam(
                                              widget.totalContractValue,
                                              ParamType.int,
                                            ),
                                            'typelocation': serializeParam(
                                              cardTable6ContractRecordList
                                                  .lastOrNull?.type,
                                              ParamType.String,
                                            ),
                                          }.withoutNulls,
                                          extra: <String, dynamic>{
                                            kTransitionInfoKey: TransitionInfo(
                                              hasTransition: true,
                                              transitionType:
                                                  PageTransitionType.fade,
                                              duration:
                                                  Duration(milliseconds: 1000),
                                            ),
                                          },
                                        );
                                      } else {
                                        context.safePop();
                                      }
                                    },
                                    text: 'Proceed',
                                    options: FFButtonOptions(
                                      height: 45.0,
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
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                  ),
                                ),
                                Container(
                                  width: 120.0,
                                  height: 45.0,
                                  child: FFButtonWidget(
                                    onPressed: () async {
                                      context.safePop();
                                    },
                                    text: 'Cancel',
                                    options: FFButtonOptions(
                                      height: 45.0,
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          16.0, 0.0, 16.0, 0.0),
                                      iconPadding:
                                          EdgeInsetsDirectional.fromSTEB(
                                              0.0, 0.0, 0.0, 0.0),
                                      color: Color(0xFFE53643),
                                      textStyle: GoogleFonts.interTight(
                                        fontSize: 16.0,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                        letterSpacing: 0.0,
                                        fontStyle: FontStyle.normal,
                                      ),
                                      elevation: 2.0,
                                      borderRadius: BorderRadius.circular(8.0),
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
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildTermItem(IconData icon, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.all(8.0),
          decoration: BoxDecoration(
            color: Color(0xFFE8F5E8),
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: Icon(
            icon,
            size: 16.0,
            color: Color(0xFF1B5E20),
          ),
        ),
        SizedBox(width: 12.0),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.inter(
              fontSize: 14.0,
              color: Color(0xFF424242),
              fontWeight: FontWeight.w400,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }
}
