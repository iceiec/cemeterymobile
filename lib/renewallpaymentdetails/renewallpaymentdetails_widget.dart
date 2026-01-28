import '/backend/backend.dart';
import '/components/transaction_renewalsummary_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/auth/firebase_auth/auth_util.dart';
import 'dart:ui';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'renewallpaymentdetails_model.dart';
export 'renewallpaymentdetails_model.dart';

class RenewallpaymentdetailsWidget extends StatefulWidget {
  const RenewallpaymentdetailsWidget({
    super.key,
    required this.contractID,
    this.initialFee,
  });

  final int? contractID;
  final double? initialFee;

  static String routeName = 'renewallpaymentdetails';
  static String routePath = '/renewallpaymentdetails';

  @override
  State<RenewallpaymentdetailsWidget> createState() =>
      _RenewallpaymentdetailsWidgetState();
}

class _RenewallpaymentdetailsWidgetState
    extends State<RenewallpaymentdetailsWidget> {
  late RenewallpaymentdetailsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  DateTime? selectedExpirationDate;
  final TextEditingController _payerNameController = TextEditingController();
  final TextEditingController _contractDurationController = TextEditingController();
  final TextEditingController _yearsController = TextEditingController();
  final TextEditingController _totalContractValueController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RenewallpaymentdetailsModel());

    // Initialize text controllers with default values
    
    // Auto-populate payer name with current user's full name
    _loadCurrentUserInfo();
  }

  @override
  void dispose() {
    _model.dispose();
    _payerNameController.dispose();
    _contractDurationController.dispose();
    _yearsController.dispose();
    _totalContractValueController.dispose();

    super.dispose();
  }

  Future<void> _loadCurrentUserInfo() async {
    try {
      final userUid = currentUserUid;
      if (userUid.isNotEmpty) {
        final currentUserDoc = await FirebaseFirestore.instance
            .collection('users')
            .doc(userUid)
            .get();
        
        if (currentUserDoc.exists) {
          final userData = currentUserDoc.data()!;
          final userName = userData['fullname'] ?? '';
          
          if (userName.isNotEmpty) {
            setState(() {
              _payerNameController.text = userName;
            });
          }
        }
      }
    } catch (e) {
      print('Error loading user info: $e');
      // Continue without user info if there's an error
    }
  }



  // Helper method to get the renewal fee amount
  double _getRenewalFee() {
    return widget.initialFee ?? 1500.0;
  }


  // Helper method to calculate years from current expiration date to new expiration date
  String _calculateYearsFromExpirationDate(ContractRecord contract) {
    if (selectedExpirationDate == null || contract.dateofexpiration == null) {
      return ''; // Return empty string if no date selected
    }
    
    final currentExpirationDate = contract.dateofexpiration!;
    final years = ((selectedExpirationDate!.year - currentExpirationDate.year) + 
                 ((selectedExpirationDate!.month - currentExpirationDate.month) / 12) + 
                 ((selectedExpirationDate!.day - currentExpirationDate.day) / 365)).round();
    return years.toString();
  }

  // Helper method to calculate breakdown details
  Map<String, double> _calculateBreakdown(ContractRecord contract) {
    if (selectedExpirationDate == null) {
      return {
        'contractAmount': 0.0,
        'years': 0.0,
        'totalContractValue': 0.0,
        'renewalFee': 0.0,
        'finalAmount': 0.0,
      };
    }
    
    final renewalFee = _getRenewalFee();
    final yearsString = _calculateYearsFromExpirationDate(contract);
    final years = double.tryParse(yearsString) ?? 0.0;
    
    // Formula: (Renewal Fee × Contract Duration) - Renewal Fee
    final totalContractValue = (renewalFee * years);
    final finalAmount = totalContractValue - renewalFee;
    
    return {
      'contractAmount': renewalFee, // Using renewal fee as the base amount
      'years': years,
      'totalContractValue': totalContractValue,
      'renewalFee': renewalFee,
      'finalAmount': finalAmount,
    };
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
            
            // Auto-set the expiration date to current expiration date + 5 years
            if (selectedExpirationDate == null && contract.dateofexpiration != null) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                setState(() {
                  selectedExpirationDate = DateTime(
                    contract.dateofexpiration!.year + 5,
                    contract.dateofexpiration!.month,
                    contract.dateofexpiration!.day,
                  );
                  
                  // Calculate and update the years display
                  final currentExpirationDate = contract.dateofexpiration!;
                  final years = ((selectedExpirationDate!.year - currentExpirationDate.year) + 
                               ((selectedExpirationDate!.month - currentExpirationDate.month) / 12) + 
                               ((selectedExpirationDate!.day - currentExpirationDate.day) / 365)).round();
                  _yearsController.text = years.toString();
                  
                  // Calculate and update the total contract value
                  final renewalFee = widget.initialFee ?? 1500.0;
                  final totalContractValue = (renewalFee * years) - renewalFee;
                  _totalContractValueController.text = '₱${totalContractValue.toStringAsFixed(2)}';
                });
              });
            }
            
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
                  Icons.refresh_rounded,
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
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header Section
              _buildHeader(),
              
              // Contract Information
              _buildContractInfo(contract),
              
              // Contract Terms Form
              _buildContractTermsForm(contract),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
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
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
          
          // Title
          Text(
            'Contract Renewal',
            style: GoogleFonts.interTight(
              fontSize: 20.0,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1B5E20),
            ),
          ),
          
          // Submit Button
          Container(
            height: 40.0,
            child: FFButtonWidget(
              onPressed: () async {
                // Validate required fields
                if (selectedExpirationDate == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Please select expiration date'),
                      backgroundColor: Colors.red,
                    ),
                  );
                  return;
                }
                
                // Get the contract data to calculate the final amount
                final contractSnapshot = await queryContractRecordOnce(
                  queryBuilder: (contractRecord) => contractRecord.where(
                    'contractID',
                    isEqualTo: widget.contractID,
                  ),
                );
                
                if (contractSnapshot.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Contract not found'),
                      backgroundColor: Colors.red,
                    ),
                  );
                  return;
                }
                
                final contract = contractSnapshot.first;
                final breakdown = _calculateBreakdown(contract);
                final renewalFee = breakdown['renewalFee']!.toInt();
                final totalContractValue = breakdown['totalContractValue']!.toInt();
                final years = breakdown['years']!.toInt();
                
                // Navigate to renewal summary with form data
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
                          child: TransactionRenewalsummaryWidget(
                            amount: renewalFee, // Pass the renewal fee for Amount field
                            years: years,
                            contractID: widget.contractID!,
                            selectedExpirationDate: selectedExpirationDate,
                            payerName: _payerNameController.text,
                            totalContractValue: totalContractValue, // Pass total contract value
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
          // First Row
          Row(
            children: [
              if (contract.type == 'Lot') ...[
                Expanded(
                  child: _buildInfoCard('Leessee', contract.leessee.isNotEmpty ? contract.leessee : 'N/A'),
                ),
                SizedBox(width: 16.0),
                Expanded(
                  child: _buildInfoCard('Lot', contract.location.isNotEmpty ? contract.location : 'N/A'),
                ),
              ] else if (contract.type == 'nitche') ...[
                Expanded(
                  child: _buildInfoCard('Nitche #', contract.location.isNotEmpty ? contract.location : 'N/A'),
                ),
              ],
            ],
          ),
          
          if (contract.type == 'Lot') ...[
            SizedBox(height: 16.0),
            Row(
              children: [
                Expanded(
                  child: _buildInfoCard('Street', contract.street.isNotEmpty ? contract.street : 'N/A'),
                ),
                SizedBox(width: 16.0),
                Expanded(
                  child: _buildInfoCard('Measurement', contract.measurement.isNotEmpty ? contract.measurement : 'N/A'),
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

  Widget _buildContractTermsForm(ContractRecord contract) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
            // Contract Terms Header
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF1B5E20),
                    Color(0xFF2E7D32),
                    Color(0xFF388E3C),
                  ],
                  stops: [0.0, 0.6, 1.0],
                ),
                borderRadius: BorderRadius.circular(16.0),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x20000000),
                    blurRadius: 12.0,
                    offset: Offset(0.0, 6.0),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 48.0,
                    height: 48.0,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: Icon(
                      Icons.description_rounded,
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
                          'Contract Terms & Financial Details',
                          style: GoogleFonts.inter(
                            fontSize: 20.0,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            SizedBox(height: 24.0),
            
            // Form Fields
            _buildFormField(
              'Payer Name*',
              _payerNameController,
              'Enter payer name',
              isRequired: true,
            ),
            
            SizedBox(height: 16.0),
            
            _buildFormField(
              'Assigned Location',
              null,
              contract.location.isNotEmpty ? contract.location : 'N/A',
              isReadOnly: true,
              value: contract.location.isNotEmpty ? contract.location : 'N/A',
            ),
            
            SizedBox(height: 16.0),
            
            _buildFormField(
              'New Effective Date',
              null,
              'Will be set to current timestamp when renewal is confirmed',
              isReadOnly: true,
              value: 'Will be set to current timestamp when renewal is confirmed',
              icon: Icons.access_time_rounded,
            ),
            
            SizedBox(height: 16.0),
            
            _buildFormField(
              'Renewal Fee (₱)*',
              null,
              '₱1500',
              isRequired: true,
              isReadOnly: true,
              value: contract.amount.isNotEmpty ? '₱${contract.amount}' : '₱1500.00',
            ),
            
            SizedBox(height: 16.0),
            
            _buildDateField(
              'New Expiration Date*',
              selectedExpirationDate,
              contract,
              isRequired: true,
            ),
            
            SizedBox(height: 16.0),
            
            _buildFormField(
              'Contract Duration (Years)',
              _yearsController,
              'Calculated from expiration date',
              isReadOnly: true,
            ),
            
            SizedBox(height: 16.0),
            
            _buildFormField(
              'Total Contract Value (₱)',
              _totalContractValueController,
              '(Renewal fee × years) - renewal fee',
              isReadOnly: true,
            ),
            
            SizedBox(height: 100.0), // Extra padding for keyboard
        ],
      ),
    );
  }

  Widget _buildFormField(String label, TextEditingController? controller, String placeholder, {bool isRequired = false, bool isReadOnly = false, String? value, IconData? icon}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 14.0,
            fontWeight: FontWeight.w600,
            color: Color(0xFF424242),
          ),
        ),
        SizedBox(height: 8.0),
        Container(
          decoration: BoxDecoration(
            color: isReadOnly ? Color(0xFFF5F5F5) : Colors.white,
            borderRadius: BorderRadius.circular(8.0),
            border: Border.all(
              color: Color(0xFFE0E0E0),
              width: 1.0,
            ),
          ),
          child: TextFormField(
            controller: controller,
            readOnly: isReadOnly,
            initialValue: isReadOnly ? value : null,
            decoration: InputDecoration(
              hintText: placeholder,
              hintStyle: GoogleFonts.inter(
                fontSize: 14.0,
                color: Color(0xFF9E9E9E),
              ),
              prefixIcon: icon != null ? Icon(icon, color: Color(0xFF757575), size: 20.0) : null,
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            ),
            style: GoogleFonts.inter(
              fontSize: 14.0,
              color: Color(0xFF424242),
            ),
            validator: isRequired ? (value) {
              if (value == null || value.isEmpty) {
                return 'This field is required';
              }
              return null;
            } : null,
          ),
        ),
      ],
    );
  }

  Widget _buildDateField(String label, DateTime? selectedDate, ContractRecord contract, {bool isRequired = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 14.0,
            fontWeight: FontWeight.w600,
            color: Color(0xFF424242),
          ),
        ),
        SizedBox(height: 8.0),
        GestureDetector(
          onTap: () async {
            final pickedDate = await showDatePicker(
              context: context,
              initialDate: selectedDate ?? DateTime.now().add(Duration(days: 365 * 5)),
              firstDate: DateTime.now().add(Duration(days: 30)),
              lastDate: DateTime.now().add(Duration(days: 365 * 50)),
              builder: (context, child) {
                return Theme(
                  data: Theme.of(context).copyWith(
                    colorScheme: ColorScheme.light(
                      primary: Color(0xFF1B5E20),
                      onPrimary: Colors.white,
                      surface: Colors.white,
                      onSurface: Colors.black,
                    ),
                  ),
                  child: child!,
                );
              },
            );
            
            if (pickedDate != null) {
              setState(() {
                selectedExpirationDate = pickedDate;
                
                // Calculate and update the years display
                final currentExpirationDate = contract.dateofexpiration!;
                final years = ((pickedDate.year - currentExpirationDate.year) + 
                             ((pickedDate.month - currentExpirationDate.month) / 12) + 
                             ((pickedDate.day - currentExpirationDate.day) / 365)).round();
                _yearsController.text = years.toString();
                
                // Calculate and update the total contract value
                final renewalFee = widget.initialFee ?? 1500.0;
                final totalContractValue = (renewalFee * years) - renewalFee;
                _totalContractValueController.text = '₱${totalContractValue.toStringAsFixed(2)}';
              });
            }
          },
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8.0),
              border: Border.all(
                color: Color(0xFFE0E0E0),
                width: 1.0,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.calendar_today_rounded,
                  color: Color(0xFF757575),
                  size: 20.0,
                ),
                SizedBox(width: 12.0),
                Expanded(
                  child: Text(
                    selectedDate != null 
                      ? '${selectedDate.day}/${selectedDate.month}/${selectedDate.year}'
                      : 'Select expiration date',
                    style: GoogleFonts.inter(
                      fontSize: 14.0,
                      color: selectedDate != null ? Color(0xFF424242) : Color(0xFF9E9E9E),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
