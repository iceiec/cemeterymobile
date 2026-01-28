import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'transaction_balancesummary_model.dart';
export 'transaction_balancesummary_model.dart';

class TransactionBalancesummaryWidget extends StatefulWidget {
  const TransactionBalancesummaryWidget({
    super.key,
    required this.amount,
    required this.contractid,
    this.deceasedName,
  });

  final int? amount;
  final int? contractid;
  final String? deceasedName;

  @override
  State<TransactionBalancesummaryWidget> createState() =>
      _TransactionBalancesummaryWidgetState();
}

class _TransactionBalancesummaryWidgetState
    extends State<TransactionBalancesummaryWidget> {
  late TransactionBalancesummaryModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TransactionBalancesummaryModel());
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
              isEqualTo: widget.contractid,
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
                          Icons.payment_rounded,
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
                            Flexible(
                              child: Text(
                                'Balance Payment Summary',
                                style: GoogleFonts.interTight(
                                  fontSize: 28.0,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF1B5E20),
                                  letterSpacing: -0.5,
                                ),
                                textAlign: TextAlign.center,
                                overflow: TextOverflow.ellipsis,
                                maxLines: 2,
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
                                    
                                    // Deceased Name Row
                                    if (widget.deceasedName != null && widget.deceasedName!.isNotEmpty) ...[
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
                                                Icons.person_off_rounded,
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
                                                    'Deceased',
                                                    style: GoogleFonts.inter(
                                                      fontSize: 12.0,
                                                      color: Color(0xFF757575),
                                                      fontWeight: FontWeight.w500,
                                                      letterSpacing: 0.5,
                                                    ),
                                                  ),
                                                  SizedBox(height: 4.0),
                                                  Text(
                                                    widget.deceasedName!,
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
                                    
                                    // Applicant Name Row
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
                                              Icons.person_add_rounded,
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
                                                  'Applicant',
                                                  style: GoogleFonts.inter(
                                                    fontSize: 12.0,
                                                    color: Color(0xFF757575),
                                                    fontWeight: FontWeight.w500,
                                                    letterSpacing: 0.5,
                                                  ),
                                                ),
                                                SizedBox(height: 4.0),
                                                Text(
                                                  _getLatestApplicantName(cardTable6ContractRecordList.lastOrNull),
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
                                                  'Balance Payment',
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
                                    
                                    // Amount Row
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
                                                  'Amount',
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
                                                    widget.amount?.toString(),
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
                                  SizedBox(height: 12.0),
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
                      
                      // Checkbox and Buttons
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
                            
                            SizedBox(height: 20.0),
                            
                            Divider(
                              thickness: 2.0,
                              color: Color(0xFFE8F5E8),
                            ),
                            
                            SizedBox(height: 20.0),
                            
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
                                                          'Are you sure you want to proceed to transaction?'),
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
                                        print('DEBUG TRANSACTION SUMMARY:');
                                        print('widget.deceasedName: ${widget.deceasedName}');
                                        print('widget.amount: ${widget.amount}');
                                        print('widget.contractid: ${widget.contractid}');
                                        
                                        context.pushNamed(
                                          TransactiondetailsbalanceWidget
                                              .routeName,
                                          queryParameters: {
                                            'amount': serializeParam(
                                              widget.amount,
                                              ParamType.int,
                                            ),
                                            'contractid': serializeParam(
                                              widget.contractid,
                                              ParamType.int,
                                            ),
                                            'years': serializeParam(
                                              0,
                                              ParamType.int,
                                            ),
                                            'type': serializeParam(
                                              'balance',
                                              ParamType.String,
                                            ),
                                            'locationtype': serializeParam(
                                              cardTable6ContractRecordList
                                                  .lastOrNull?.type,
                                              ParamType.String,
                                            ),
                                            'deceasedName': serializeParam(
                                              widget.deceasedName ?? '',
                                              ParamType.String,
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
                                      color: Color(0xFF4F3CE3),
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
}
