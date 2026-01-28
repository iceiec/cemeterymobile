import '/backend/backend.dart';
import '/components/transaction_balancesummary_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'balanceepaymentdetails_model.dart';
export 'balanceepaymentdetails_model.dart';

class BalanceepaymentdetailsWidget extends StatefulWidget {
  const BalanceepaymentdetailsWidget({
    super.key,
    required this.contractID,
    this.deceasedName,
  });

  final int? contractID;
  final String? deceasedName;

  static String routeName = 'balanceepaymentdetails';
  static String routePath = '/balanceepaymentdetails';

  @override
  State<BalanceepaymentdetailsWidget> createState() =>
      _BalanceepaymentdetailsWidgetState();
}

class _BalanceepaymentdetailsWidgetState
    extends State<BalanceepaymentdetailsWidget> {
  late BalanceepaymentdetailsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BalanceepaymentdetailsModel());

    _model.amountTextController ??= TextEditingController();
    _model.amountFocusNode ??= FocusNode();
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
        body: StreamBuilder<List<ContractRecord>>(
          stream: queryContractRecord(
            queryBuilder: (contractRecord) => contractRecord.where(
              'contractID',
              isEqualTo: widget.contractID,
            ),
          ),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return _buildLoadingScreen();
            }
            
            List<ContractRecord> contracts = snapshot.data!;
            if (contracts.isEmpty) {
              return _buildNoContractScreen();
            }

            final contract = contracts.first;
            return _buildMainContent(contract);
          },
        ),
      ),
    );
  }

  Widget _buildLoadingScreen() {
    return Scaffold(
      backgroundColor: Color(0xFFF8F9FA),
      body: Center(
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
                'Loading Contract...',
                style: GoogleFonts.interTight(
                  fontSize: 20.0,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1B5E20),
                ),
              ),
              SizedBox(height: 8.0),
              Text(
                'Please wait while we fetch contract details',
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
      ),
    );
  }

  Widget _buildNoContractScreen() {
    return Scaffold(
      backgroundColor: Color(0xFFF8F9FA),
      body: Center(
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
                  Icons.error_outline_rounded,
                  size: 48.0,
                  color: Color(0xFFD32F2F),
                ),
              ),
              SizedBox(height: 24.0),
              Text(
                'Contract Not Found',
                style: GoogleFonts.interTight(
                  fontSize: 20.0,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFFD32F2F),
                ),
              ),
              SizedBox(height: 8.0),
              Text(
                'The requested contract could not be found',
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
      ),
    );
  }

  Widget _buildMainContent(ContractRecord contract) {
    return SafeArea(
      child: Container(
        width: double.infinity,
        height: double.infinity,
        constraints: BoxConstraints(maxWidth: 570.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.0),
          boxShadow: [
            BoxShadow(
              color: Color(0x15000000),
              blurRadius: 24.0,
              offset: Offset(0.0, 12.0),
            ),
          ],
        ),
        child: Column(
          children: [
            // Header Section
            _buildHeader(contract),
            
            // Scrollable Content
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    // Contract Information
                    _buildContractInfo(contract),
                    
                    // Payment Section
                    _buildPaymentSection(contract),
                    
                    // Extra padding for keyboard
                    SizedBox(height: 100.0),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(ContractRecord contract) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.0),
          topRight: Radius.circular(16.0),
        ),
        border: Border(
          bottom: BorderSide(
            color: Color(0xFFE8F5E8),
            width: 1.0,
          ),
        ),
      ),
      child: Row(
        children: [
          // Back Button
          Container(
            decoration: BoxDecoration(
              color: Color(0xFFE8F5E8),
              borderRadius: BorderRadius.circular(16.0),
              border: Border.all(
                color: Color(0xFFE8F5E8),
                width: 2.0,
              ),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(16.0),
              onTap: () async {
                context.safePop();
              },
              child: Padding(
                padding: EdgeInsets.all(12.0),
                child: Icon(
                  Icons.arrow_back_rounded,
                  color: Color(0xFF1B5E20),
                  size: 24.0,
                ),
              ),
            ),
          ),
          
          SizedBox(width: 16.0),
          
          // Title - Flexible to prevent overflow
          Expanded(
            child: Text(
              'Balance Payment',
              style: GoogleFonts.interTight(
                fontSize: 20.0,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1B5E20),
              ),
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),
          
          SizedBox(width: 16.0),
          
          // Submit Button
          Container(
            height: 40.0,
            child: FFButtonWidget(
              onPressed: () async {
                if (_model.amountTextController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Please enter an amount to pay'),
                      backgroundColor: Color(0xFFD32F2F),
                    ),
                  );
                  return;
                }
                
                // Parse the entered amount
                final enteredAmount = int.tryParse(_model.amountTextController.text);
                if (enteredAmount == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Please enter a valid amount'),
                      backgroundColor: Color(0xFFD32F2F),
                    ),
                  );
                  return;
                }
                
                // Get the contract balance for validation
                final contractBalance = contract.balance;
                
                // Get minimum amount from contract's amount column
                final contractAmount = contract.amount.isNotEmpty ? double.tryParse(contract.amount) ?? 1500 : 1500;
                final minimumAmount = contractAmount.round();
                
                // Debug prints to check values
                print('DEBUG AMOUNT VALIDATION:');
                print('Total balance: $contractBalance');
                print('Contract amount (minimum): $minimumAmount');
                print('Entered amount: $enteredAmount');
                
                // Validate minimum amount
                if (enteredAmount < minimumAmount) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Minimum payment amount is ₱${minimumAmount.toString()}'),
                      backgroundColor: Color(0xFFD32F2F),
                    ),
                  );
                  return;
                }
                
                // Validate maximum amount (cannot exceed balance)
                if (enteredAmount > contractBalance) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Amount cannot exceed remaining balance of ₱${contractBalance.toString()}'),
                      backgroundColor: Color(0xFFD32F2F),
                    ),
                  );
                  return;
                }
                
                await showModalBottomSheet(
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  enableDrag: false,
                  context: context,
                  builder: (context) {
                    return WebViewAware(
                      child: GestureDetector(
                        onTap: () {
                          FocusScope.of(context).unfocus();
                          FocusManager.instance.primaryFocus?.unfocus();
                        },
                        child: Padding(
                          padding: MediaQuery.viewInsetsOf(context),
                          child: Builder(
                            builder: (context) {
                              print('DEBUG BALANCE PAYMENT DETAILS:');
                              print('widget.deceasedName: ${widget.deceasedName}');
                              print('widget.contractID: ${widget.contractID}');
                              print('amount: ${int.parse(_model.amountTextController.text)}');
                              
                              return TransactionBalancesummaryWidget(
                                amount: int.parse(_model.amountTextController.text),
                                contractid: widget.contractID!,
                                deceasedName: widget.deceasedName,
                              );
                            },
                          ),
                        ),
                      ),
                    );
                  },
                ).then((value) => safeSetState(() {}));
              },
              text: 'Submit',
              icon: Icon(Icons.check_circle_rounded, size: 16.0),
              options: FFButtonOptions(
                height: 40.0,
                padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                color: Color(0xFF1B5E20),
                textStyle: GoogleFonts.inter(
                  fontSize: 14.0,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
                elevation: 0.0,
                borderSide: BorderSide(color: Colors.transparent, width: 1.0),
                borderRadius: BorderRadius.circular(12.0),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContractInfo(ContractRecord contract) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Header
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  color: Color(0xFFE8F5E8),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: Icon(
                  Icons.description_rounded,
                  color: Color(0xFF1B5E20),
                  size: 24.0,
                ),
              ),
              SizedBox(width: 16.0),
              Text(
                'Contract Information',
                style: GoogleFonts.interTight(
                  fontSize: 22.0,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1B5E20),
                ),
              ),
            ],
          ),
          
          SizedBox(height: 24.0),
          
          // Contract Details Grid
          _buildContractDetailsGrid(contract),
          
          SizedBox(height: 24.0),
          
          // View Deceased Button - HIDDEN
          // SizedBox(
          //   width: double.infinity,
          //   child: FFButtonWidget(
          //     onPressed: () async {
          //       await showModalBottomSheet(
          //         isScrollControlled: true,
          //         backgroundColor: Colors.transparent,
          //         enableDrag: false,
          //         context: context,
          //         builder: (context) {
          //           return WebViewAware(
          //             child: GestureDetector(
          //               onTap: () {
          //                 FocusScope.of(context).unfocus();
          //                 FocusManager.instance.primaryFocus?.unfocus();
          //               },
          //               child: Padding(
          //                 padding: MediaQuery.viewInsetsOf(context),
          //                 child: ListaWidget(contractid: widget.contractID!),
          //               ),
          //             ),
          //           );
          //         },
          //       ).then((value) => safeSetState(() {}));
          //     },
          //     text: 'View Deceased',
          //     options: FFButtonOptions(
          //       height: 48.0,
          //       padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
          //       iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
          //       color: Color(0xFF1B5E20),
          //       textStyle: GoogleFonts.inter(
          //         fontSize: 16.0,
          //         fontWeight: FontWeight.w600,
          //         color: Colors.white,
          //       ),
          //       elevation: 0.0,
          //       borderRadius: BorderRadius.circular(12.0),
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }

  Widget _buildContractDetailsGrid(ContractRecord contract) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(color: Color(0xFFE8F5E8), width: 1.0),
      ),
      child: Column(
        children: [
          // Deceased Name and Applicant Row
          Row(
            children: [
              if (widget.deceasedName != null && widget.deceasedName!.isNotEmpty) ...[
                Expanded(
                  child: _buildInfoCard('Deceased', widget.deceasedName!),
                ),
                SizedBox(width: 16.0),
              ],
              Expanded(
                child: _buildInfoCard(
                  'Applicant', 
                  _getLatestApplicantName(contract)
                ),
              ),
            ],
          ),
          
          SizedBox(height: 16.0),
          
          // First Row
          Row(
            children: [
              if (contract.type == 'Lot') ...[
                Expanded(
                  child: _buildInfoCard('Leessee', contract.leessee),
                ),
                SizedBox(width: 16.0),
                Expanded(
                  child: _buildInfoCard('Lot', contract.location),
                ),
              ] else if (contract.type == 'nitche') ...[
                Expanded(
                  child: _buildInfoCard('Nitche #', contract.location),
                ),
              ],
            ],
          ),
          
          if (contract.type == 'Lot') ...[
            SizedBox(height: 16.0),
            Row(
              children: [
                Expanded(
                  child: _buildInfoCard('Street', contract.street),
                ),
                SizedBox(width: 16.0),
                Expanded(
                  child: _buildInfoCard('Measurement', contract.measurement),
                ),
              ],
            ),
          ],
          
          SizedBox(height: 16.0),
          Row(
            children: [
              Expanded(
                child: _buildInfoCard(
                  'Date Effective',
                  dateTimeFormat("yMMMd", contract.dateEffective),
                ),
              ),
              SizedBox(width: 16.0),
              Expanded(
                child: _buildInfoCard(
                  'Date of Expiration',
                  dateTimeFormat("yMMMd", contract.dateofexpiration),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(String label, String value) {
    return Container(
      padding: EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: Color(0xFFE8F5E8), width: 1.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 12.0,
              color: Color(0xFF757575),
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 8.0),
          Text(
            value,
            style: GoogleFonts.inter(
              fontSize: 16.0,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1B5E20),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentSection(ContractRecord contract) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Payment Header
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF1B5E20), Color(0xFF2E7D32)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16.0),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(12.0),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: Icon(
                    Icons.payment_rounded,
                    color: Colors.white,
                    size: 24.0,
                  ),
                ),
                SizedBox(width: 16.0),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Balance Payment',
                        style: GoogleFonts.inter(
                          fontSize: 20.0,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 4.0),
                      Text(
                        'Complete your payment to proceed',
                        style: GoogleFonts.inter(
                          fontSize: 14.0,
                          color: Colors.white.withOpacity(0.8),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          SizedBox(height: 24.0),
          
          // Payment Details
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(24.0),
            decoration: BoxDecoration(
              color: Color(0xFFF8F9FA),
              borderRadius: BorderRadius.circular(16.0),
              border: Border.all(color: Color(0xFFE8F5E8), width: 1.0),
            ),
            child: Column(
              children: [
                // Remaining Balance
                _buildPaymentRow(
                  'Remaining Balance from Previous Contract',
                  '₱${contract.balance.toString()}',
                  Icons.account_balance_wallet_rounded,
                ),
                
                Divider(height: 32.0, color: Color(0xFFE8F5E8)),
                
                // Amount to Pay
                _buildPaymentRow(
                  'Amount to Pay (Php)',
                  'Enter amount below',
                  Icons.payment_rounded,
                  isInput: true,
                ),
                
                SizedBox(height: 16.0),
                
                // Amount Input Field
                Container(
                  width: double.infinity,
                  child: TextFormField(
                    controller: _model.amountTextController,
                    focusNode: _model.amountFocusNode,
                    keyboardType: TextInputType.number,
                    onChanged: (value) {
                      // Trigger validation on text change
                      safeSetState(() {});
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter an amount';
                      }
                      
                      final amount = int.tryParse(value);
                      if (amount == null) {
                        return 'Please enter a valid number';
                      }
                      
                      final totalBalance = contract.balance;
                      final contractAmount = contract.amount.isNotEmpty ? double.tryParse(contract.amount) ?? 1500 : 1500;
                      final minimumAmount = contractAmount.round();
                      
                      // Debug prints for validator
                      print('DEBUG VALIDATOR:');
                      print('Total balance: $totalBalance');
                      print('Contract amount (minimum): $minimumAmount');
                      print('Checking amount: $amount');
                      
                      if (amount < minimumAmount) {
                        return 'Minimum payment amount is ₱${minimumAmount.toString()}';
                      }
                      
                      if (amount > totalBalance) {
                        return 'Amount cannot exceed balance of ₱${totalBalance.toString()}';
                      }
                      
                      return null;
                    },
                    decoration: InputDecoration(
                      hintText: 'Minimum amount is ₱${(contract.amount.isNotEmpty ? double.tryParse(contract.amount) ?? 1500 : 1500).round()}',
                      hintStyle: GoogleFonts.inter(
                        color: Color(0xFF757575),
                        fontSize: 14.0,
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: BorderSide(color: Color(0xFFE8F5E8)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: BorderSide(
                          color: _getBorderColor(contract),
                          width: 2.0,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: BorderSide(
                          color: _getBorderColor(contract),
                          width: 2.0,
                        ),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: BorderSide(color: Color(0xFFD32F2F), width: 2.0),
                      ),
                      focusedErrorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: BorderSide(color: Color(0xFFD32F2F), width: 2.0),
                      ),
                      contentPadding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
                    ),
                    style: GoogleFonts.inter(
                      fontSize: 16.0,
                      fontWeight: FontWeight.w600,
                      color: _getTextColor(contract),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentRow(String label, String value, IconData icon, {bool isInput = false}) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(8.0),
          decoration: BoxDecoration(
            color: Color(0xFFE8F5E8),
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: Icon(
            icon,
            color: Color(0xFF1B5E20),
            size: 20.0,
          ),
        ),
        SizedBox(width: 16.0),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: GoogleFonts.inter(
                  fontSize: 14.0,
                  color: Color(0xFF757575),
                  fontWeight: FontWeight.w500,
                ),
              ),
              if (!isInput) ...[
                SizedBox(height: 4.0),
                Text(
                  value,
                  style: GoogleFonts.inter(
                    fontSize: 18.0,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1B5E20),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Color _getBorderColor(ContractRecord contract) {
    final text = _model.amountTextController.text;
    if (text.isNotEmpty) {
      final amount = int.tryParse(text);
      if (amount != null) {
        final totalBalance = contract.balance;
        final contractAmount = contract.amount.isNotEmpty ? double.tryParse(contract.amount) ?? 1500 : 1500;
        final minimumAmount = contractAmount.round();
        
        // Debug print for border color
        print('DEBUG BORDER COLOR:');
        print('Total balance: $totalBalance');
        print('Contract amount (minimum): $minimumAmount');
        print('Amount: $amount');
        
        // Check if amount is valid
        if (amount < minimumAmount) {
          return Color(0xFFD32F2F); // Red for amounts below minimum
        }
        if (amount > contract.balance) {
          return Color(0xFFD32F2F); // Red for amounts exceeding balance
        }
      }
    }
    return Color(0xFF1B5E20); // Green for valid amounts
  }

  Color _getTextColor(ContractRecord contract) {
    final text = _model.amountTextController.text;
    if (text.isNotEmpty) {
      final amount = int.tryParse(text);
      if (amount != null) {
        final contractAmount = contract.amount.isNotEmpty ? double.tryParse(contract.amount) ?? 1500 : 1500;
        final minimumAmount = contractAmount.round();
        
        // Check if amount is valid
        if (amount < minimumAmount) {
          return Color(0xFFD32F2F); // Red for amounts below minimum
        }
        if (amount > contract.balance) {
          return Color(0xFFD32F2F); // Red for amounts exceeding balance
        }
      }
    }
    return Color(0xFF1B5E20); // Green for valid amounts
  }

  String _getLatestApplicantName(ContractRecord contract) {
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
