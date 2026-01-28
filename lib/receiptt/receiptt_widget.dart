import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'receiptt_model.dart';
export 'receiptt_model.dart';

class ReceipttWidget extends StatefulWidget {
  const ReceipttWidget({
    super.key,
    required this.amount,
    this.balanceBeforePayment,
    this.balanceAfterPayment,
    this.paymentMethod,
    this.deceased,
    this.applicant,
    this.newExpirationDate,
    this.transactionId,
  });

  final String? amount;
  final String? balanceBeforePayment;
  final String? balanceAfterPayment;
  final String? paymentMethod;
  final String? deceased;
  final String? applicant;
  final DateTime? newExpirationDate;
  final String? transactionId;

  static String routeName = 'receiptt';
  static String routePath = '/receiptt';

  @override
  State<ReceipttWidget> createState() => _ReceipttWidgetState();
}

class _ReceipttWidgetState extends State<ReceipttWidget> {
  late ReceipttModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ReceipttModel());
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Get payment method from widget parameter
    final paymentMethod = widget.paymentMethod ?? 'Credit/Debit Card';
    
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: Color(0xFFF8F9FA),
      body: SafeArea(
        top: true,
        child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
              // Header with close button
              Container(
                width: double.infinity,
                padding: EdgeInsetsDirectional.fromSTEB(24.0, 16.0, 24.0, 16.0),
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
              child: Row(
                mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                    Text(
                      'Payment Receipt',
                      style: GoogleFonts.interTight(
                        fontSize: 20.0,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1B5E20),
                        letterSpacing: -0.5,
                      ),
                    ),
                  FlutterFlowIconButton(
                      borderColor: Colors.transparent,
                      borderRadius: 20.0,
                      borderWidth: 1.0,
                      buttonSize: 40.0,
                    icon: Icon(
                      Icons.close_rounded,
                        color: Color(0xFF757575),
                        size: 20.0,
                    ),
                    onPressed: () async {
                      context.pushNamed(NewdashboardWidget.routeName);
                    },
                  ),
                ],
              ),
            ),
              
              // Success Header Section
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(32.0),
                child: Column(
                  children: [
                    // Success Icon
            Container(
                      width: 100.0,
                      height: 100.0,
              decoration: BoxDecoration(
                        color: Color(0xFFE8F5E8),
                shape: BoxShape.circle,
                border: Border.all(
                          color: Color(0xFF1B5E20),
                          width: 3.0,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Color(0x20000000),
                            blurRadius: 16.0,
                            offset: Offset(0.0, 8.0),
                          ),
                        ],
                      ),
                child: Icon(
                  Icons.check_rounded,
                        color: Color(0xFF1B5E20),
                        size: 50.0,
                      ),
                    ),
                    SizedBox(height: 24.0),
                    
                    // Success Text
                    Text(
                      'Payment Successful!',
                      style: GoogleFonts.interTight(
                        fontSize: 28.0,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1B5E20),
                        letterSpacing: -1.0,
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
                    ),
                    SizedBox(height: 32.0),
                    
                    // Amount Display
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(24.0),
                      decoration: BoxDecoration(
                        color: Color(0xFF1B5E20),
                        borderRadius: BorderRadius.circular(20.0),
                        boxShadow: [
                          BoxShadow(
                            color: Color(0x30000000),
                            blurRadius: 20.0,
                            offset: Offset(0.0, 10.0),
                  ),
                ],
              ),
                      child: Column(
                children: [
                          Text(
                            'Amount Paid',
                            style: GoogleFonts.inter(
                              fontSize: 16.0,
                              fontWeight: FontWeight.w500,
                              color: Colors.white70,
                            ),
                          ),
                          SizedBox(height: 8.0),
                          Text(
                            '₱${widget.amount}',
                            style: GoogleFonts.interTight(
                              fontSize: 36.0,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: -1.0,
                            ),
                          ),
                        ],
                    ),
                  ),
                ],
              ),
            ),
              
              // Receipt Details Card
              Container(
                width: double.infinity,
                margin: EdgeInsets.symmetric(horizontal: 24.0),
                padding: EdgeInsets.all(24.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20.0),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x08000000),
                      blurRadius: 16.0,
                      offset: Offset(0.0, 4.0),
                    ),
                  ],
                  border: Border.all(
                    color: Color(0xFFE8F5E8),
                    width: 1.0,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Receipt Header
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
                            Icons.receipt_long_rounded,
                            color: Color(0xFF1B5E20),
                            size: 20.0,
                          ),
                        ),
                        SizedBox(width: 16.0),
                        Text(
                          'Payment Receipt',
                          style: GoogleFonts.inter(
                            fontSize: 18.0,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF1B5E20),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24.0),
                    
                    // Transaction Details
                    _buildDetailRow('Transaction ID', widget.transactionId ?? 'N/A'),
                    _buildDetailRow('Deceased', widget.deceased ?? 'N/A'),
                    _buildDetailRow('Applicant', widget.applicant ?? 'N/A'),
                    _buildDetailRow('Date', '${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}'),
                    _buildDetailRow('Time', '${DateTime.now().hour}:${DateTime.now().minute.toString().padLeft(2, '0')}'),
                    _buildDetailRow('Payment Method', _getPaymentMethodDisplay(paymentMethod)),
                    _buildDetailRow('Status', 'Completed'),
                    
                    SizedBox(height: 24.0),
                    Divider(height: 1.0, color: Color(0xFFE8F5E8)),
                    SizedBox(height: 24.0),
                    
                    // Balance Information Section
                    if (widget.balanceBeforePayment != null && widget.balanceAfterPayment != null) ...[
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
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.account_balance_wallet_rounded,
                                  color: Color(0xFF1B5E20),
                                  size: 20.0,
                                ),
                                SizedBox(width: 8.0),
                                Text(
                                  'Balance Information',
                                  style: GoogleFonts.inter(
                                    fontSize: 16.0,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF1B5E20),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 16.0),
                            _buildBalanceDetailRow('Balance Before Payment:', '₱${widget.balanceBeforePayment}'),
                            _buildBalanceDetailRow('Payment Amount:', '₱${widget.amount}'),
                            _buildBalanceDetailRow('Balance After Payment:', '₱${widget.balanceAfterPayment}'),
                          ],
                        ),
                      ),
                      SizedBox(height: 24.0),
                    ],
                    
                    // New Expiration Date Section (for renewal payments)
                    if (widget.newExpirationDate != null) ...[
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(20.0),
                        decoration: BoxDecoration(
                          color: Color(0xFFE8F5E8),
                          borderRadius: BorderRadius.circular(16.0),
                          border: Border.all(
                            color: Color(0xFF1B5E20),
                            width: 1.0,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.calendar_today_rounded,
                                  color: Color(0xFF1B5E20),
                                  size: 20.0,
                                ),
                                SizedBox(width: 8.0),
                                Text(
                                  'Contract Renewal',
                                  style: GoogleFonts.inter(
                                    fontSize: 16.0,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF1B5E20),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 16.0),
                            _buildBalanceDetailRow('New Expiration Date:', dateTimeFormat("yMMMd", widget.newExpirationDate!)),
                          ],
                        ),
                      ),
                      SizedBox(height: 24.0),
                    ],
                    
                    // Bank Details
                    _buildDetailRow('Bank', 'Land Bank of the Philippines'),
                    _buildDetailRow('Account Name', 'Municipality of Baliwag'),
                    _buildDetailRow('Account Number', '0101-2407-03'),
                  ],
                ),
              ),
              
              SizedBox(height: 24.0),
              
              // Payment Flow Visualization
              Container(
                width: double.infinity,
                margin: EdgeInsets.symmetric(horizontal: 24.0),
                padding: EdgeInsets.all(24.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20.0),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x08000000),
                      blurRadius: 16.0,
                      offset: Offset(0.0, 4.0),
                    ),
                  ],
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
                        fontSize: 18.0,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1B5E20),
                      ),
                    ),
                    SizedBox(height: 24.0),
                    
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        // You
                        Column(
                          children: [
                            Container(
                              width: 60.0,
                              height: 60.0,
                              decoration: BoxDecoration(
                                color: Color(0xFFE8F5E8),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Color(0xFF1B5E20),
                                  width: 2.0,
                                ),
                              ),
                              child: Icon(
                                Icons.person_rounded,
                                color: Color(0xFF1B5E20),
                                size: 30.0,
                              ),
                            ),
                            SizedBox(height: 8.0),
                            Text(
                              'You',
                              style: GoogleFonts.inter(
                                fontSize: 14.0,
                                fontWeight: FontWeight.w500,
                                color: Color(0xFF1B5E20),
                              ),
                            ),
                          ],
                        ),
                        
                        // Arrow
                        Column(
                children: [
                  Container(
                              width: 40.0,
                              height: 2.0,
                    decoration: BoxDecoration(
                                color: Color(0xFFE8F5E8),
                                borderRadius: BorderRadius.circular(1.0),
                              ),
                            ),
                            SizedBox(height: 8.0),
                            Icon(
                              Icons.arrow_forward_rounded,
                              color: Color(0xFF1B5E20),
                              size: 20.0,
                      ),
                    ],
                  ),
                        
                        // Municipality
                        Column(
                          children: [
                  Container(
                              width: 60.0,
                              height: 60.0,
                    decoration: BoxDecoration(
                                color: Color(0xFFE8F5E8),
                      shape: BoxShape.circle,
                      border: Border.all(
                                  color: Color(0xFF1B5E20),
                        width: 2.0,
                      ),
                    ),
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
                            SizedBox(height: 8.0),
                            Text(
                              'Municipality\nof Baliwag',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.inter(
                                fontSize: 12.0,
                                fontWeight: FontWeight.w500,
                                color: Color(0xFF1B5E20),
                              ),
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
              Container(
                width: double.infinity,
                margin: EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  children: [
                    FFButtonWidget(
                      onPressed: () async {
                        // Download receipt functionality
                      },
                      text: 'Download Receipt',
                      options: FFButtonOptions(
                        width: double.infinity,
                        height: 56.0,
                        padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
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
                        borderRadius: BorderRadius.circular(16.0),
                      ),
                    ),
                    SizedBox(height: 16.0),
                    FFButtonWidget(
                      onPressed: () async {
                        context.pushNamed(NewdashboardWidget.routeName);
                      },
                      text: 'Back to Dashboard',
                      options: FFButtonOptions(
                        width: double.infinity,
                        height: 56.0,
                        padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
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
                        borderRadius: BorderRadius.circular(16.0),
                        borderSide: BorderSide(
                          color: Color(0xFF1B5E20),
                          width: 2.0,
                        ),
              ),
            ),
          ],
                ),
              ),
              
              SizedBox(height: 32.0),
            ],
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

  Widget _buildBalanceDetailRow(String label, String value) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 3,
            child: Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 14.0,
                color: Color(0xFF424242),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              value,
              style: GoogleFonts.inter(
                fontSize: 16.0,
                color: Color(0xFF1B5E20),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getPaymentMethodDisplay(String paymentMethod) {
    if (paymentMethod.isEmpty) {
      return 'Credit/Debit Card'; // Default fallback
    }
    
    switch (paymentMethod.toLowerCase()) {
      case 'paymongo':
        return 'PayMongo';
      case 'credit/debit card':
        return 'Stripe (Credit/Debit Card)';
      case 'card':
        return 'Stripe (Credit/Debit Card)';
      default:
        return paymentMethod; // Return as-is if not recognized
    }
  }
}
