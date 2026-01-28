import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'pay_decease_model.dart';
import '/balanceepaymentdetails/balanceepaymentdetails_widget.dart';
import '/renewallpaymentdetails/renewallpaymentdetails_widget.dart';
import '../services/audit_trail_service.dart';
export 'pay_decease_model.dart';

class PayDeceaseWidget extends StatefulWidget {
  const PayDeceaseWidget({super.key});

  static String routeName = 'PayDecease';
  static String routePath = '/payDecease';

  @override
  State<PayDeceaseWidget> createState() => _PayDeceaseWidgetState();
}

class _PayDeceaseWidgetState extends State<PayDeceaseWidget>
    with TickerProviderStateMixin {
  late PayDeceaseModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PayDeceaseModel());
    _searchController.addListener(_onSearchChanged);
    
    // Log payment page access
    AuditTrailService().logPaymentAction('PAGE_ACCESS', details: 'User accessed payment page');
  }

  void _onSearchChanged() {
    setState(() {
      _searchQuery = _searchController.text.toLowerCase();
    });
    
    // Log search action
    if (_searchQuery.isNotEmpty) {
      AuditTrailService().logPaymentAction('SEARCH', details: 'User searched for: $_searchQuery');
    }
  }

  List<Map<String, dynamic>> _filterCombinedData(List<Map<String, dynamic>> combinedData) {
    if (_searchQuery.isEmpty) {
      return combinedData;
    }

    return combinedData.where((data) {
      final deceasedRecord = data['deceasedRecord'] as RegisteredDeceasedUserRecord;
      final contract = data['contract'] as ContractRecord;
      final applicantName = deceasedRecord.applicants.toLowerCase();
      final deceasedName = deceasedRecord.registeredDeceased.toLowerCase();
      final documentId = contract.reference.id.toLowerCase();
      
      return applicantName.contains(_searchQuery) || 
             deceasedName.contains(_searchQuery) ||
             documentId.contains(_searchQuery);
    }).toList();
  }

  @override
  void dispose() {
    _model.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Check if user is authenticated
    if (!loggedIn) {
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
                    color: Color(0xFFFFEBEE),
                    borderRadius: BorderRadius.circular(20.0),
                  ),
                  child: Icon(
                    Icons.lock_rounded,
                    size: 48.0,
                    color: Color(0xFFD32F2F),
                  ),
                ),
                SizedBox(height: 24.0),
                Text(
                  'Authentication Required',
                  style: GoogleFonts.interTight(
                    fontSize: 20.0,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFD32F2F),
                  ),
                ),
                SizedBox(height: 8.0),
                Text(
                  'Please log in to view your contracts',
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
    
    // Debug: Print current user information
    if (kDebugMode) {
      print('PayDecease - loggedIn: $loggedIn');
      print('PayDecease - currentUser: $currentUser');
      print('PayDecease - currentUserReference?.id: ${currentUserReference?.id}');
      print('PayDecease - currentUserUid: $currentUserUid');
      print('PayDecease - currentUserEmail: $currentUserEmail');
      
      // Test query to see if there's any data in the collection
      FirebaseFirestore.instance
          .collection('registeredDeceasedUser')
          .limit(5)
          .get()
          .then((snapshot) {
        print('PayDecease - Total records in collection: ${snapshot.docs.length}');
        for (var doc in snapshot.docs) {
          print('PayDecease - Sample record userID: ${doc.data()['userID']}, contractID: ${doc.data()['contractID']}');
        }
      });
    }
    
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('registeredDeceasedUser')
          .where(Filter.or(
            Filter(
              'userID',
              isEqualTo: currentUserReference?.id,
            ),
            Filter(
              'regisEmail',
              arrayContains: currentUserEmail,
            ),
          ))
          .snapshots(),
      builder: (context, snapshot) {
        // Debug: Print snapshot information
        if (kDebugMode) {
          print('PayDecease - snapshot.hasData: ${snapshot.hasData}');
          print('PayDecease - snapshot.data: ${snapshot.data}');
          print('PayDecease - snapshot.data.docs length: ${snapshot.data?.docs.length}');
        }
        
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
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
                      'Loading Contracts...',
                      style: GoogleFonts.interTight(
                        fontSize: 20.0,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1B5E20),
                      ),
                    ),
                    SizedBox(height: 8.0),
                    Text(
                      'Please wait while we fetch your contract information',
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
        
        // Convert QuerySnapshot to List<RegisteredDeceasedUserRecord>
        List<RegisteredDeceasedUserRecord> registeredDeceasedList = snapshot.data!.docs
            .map((doc) => RegisteredDeceasedUserRecord.fromSnapshot(doc))
            .toList();
            
        // Debug: Print the actual data
        if (kDebugMode) {
          print('PayDecease - registeredDeceasedList length: ${registeredDeceasedList.length}');
          for (var record in registeredDeceasedList) {
            print('PayDecease - Record userID: ${record.userID}, contractID: ${record.contractID}, registeredDeceased: ${record.registeredDeceased}');
          }
        }
        
        // Get unique contract IDs to query contract details
        List<int> contractIds = registeredDeceasedList
            .map((record) => record.contractID)
            .where((id) => id > 0)
            .toSet()
            .toList();
        
        if (contractIds.isEmpty) {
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
                        Icons.description_rounded,
                        size: 48.0,
                        color: Color(0xFF1B5E20),
                      ),
                    ),
                    SizedBox(height: 24.0),
                    Text(
                      'No Contracts Found',
                      style: GoogleFonts.interTight(
                        fontSize: 20.0,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1B5E20),
                      ),
                    ),
                    SizedBox(height: 8.0),
                    Text(
                      'You don\'t have any cemetery contracts yet',
                      style: GoogleFonts.inter(
                        fontSize: 14.0,
                        color: Color(0xFF757575),
                        fontWeight: FontWeight.w400,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 24.0),
                    ElevatedButton(
                      onPressed: () {
                        context.pop();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF1B5E20),
                        foregroundColor: Colors.white,
                        elevation: 0.0,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.arrow_back_rounded,
                            size: 18.0,
                          ),
                          SizedBox(width: 8.0),
                          Text(
                            'Go Back',
                            style: GoogleFonts.inter(
                              fontSize: 14.0,
                              fontWeight: FontWeight.w600,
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
        }
        
        return StreamBuilder<List<ContractRecord>>(
          stream: queryContractRecord(
            queryBuilder: (contractRecord) => contractRecord.where(
              'contractID',
              whereIn: contractIds,
            ),
          ),
          builder: (context, contractSnapshot) {
            if (!contractSnapshot.hasData) {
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
                            Icons.description_rounded,
                            size: 48.0,
                            color: Color(0xFF1B5E20),
                          ),
                        ),
                        SizedBox(height: 24.0),
                        Text(
                          'Loading Contract Details...',
                          style: GoogleFonts.interTight(
                            fontSize: 20.0,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF1B5E20),
                          ),
                        ),
                        SizedBox(height: 8.0),
                        Text(
                          'Please wait while we fetch contract information',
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
            
            List<ContractRecord> contractList = contractSnapshot.data!;
            
            // Create a map of contract ID to contract record for easy lookup
            Map<int, ContractRecord> contractMap = {};
            for (var contract in contractList) {
              contractMap[contract.contractID] = contract;
            }
            
            // Combine the data
            List<Map<String, dynamic>> combinedData = [];
            for (var deceasedRecord in registeredDeceasedList) {
              var contract = contractMap[deceasedRecord.contractID];
              if (contract != null) {
                combinedData.add({
                  'deceasedRecord': deceasedRecord,
                  'contract': contract,
                });
              }
            }

            // Filter data based on search query
            List<Map<String, dynamic>> filteredData = _filterCombinedData(combinedData);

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
                        leading: Container(
                          margin: EdgeInsets.only(left: 8.0),
                          child: FlutterFlowIconButton(
                            borderColor: Colors.transparent,
                            borderRadius: 16.0,
                            borderWidth: 0.0,
                            buttonSize: 48.0,
                            icon: Icon(
                              Icons.arrow_back_rounded,
                              color: Color(0xFF1B5E20),
                              size: 24.0,
                            ),
                            onPressed: () async {
                              context.pop();
                            },
                          ),
                        ),
                        title: Column(
                          children: [
                            Text(
                              'Pay Contract',
                              style: GoogleFonts.interTight(
                                fontSize: 20.0,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF1B5E20),
                                letterSpacing: -0.5,
                              ),
                            ),
                          ],
                        ),
                        actions: [],
                        centerTitle: true,
                        toolbarHeight: 80.0,
                        elevation: 0.0,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(24.0),
                            bottomRight: Radius.circular(24.0),
                          ),
                        ),
                      )
                    : null,
                body: SafeArea(
                  top: true,
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header Section
                      Container(
                        width: double.infinity,
                        margin: EdgeInsetsDirectional.fromSTEB(
                          isMobileWidth(context) ? 16.0 : 24.0,
                          isMobileWidth(context) ? 16.0 : 24.0,
                          isMobileWidth(context) ? 16.0 : 24.0,
                          isMobileWidth(context) ? 12.0 : 16.0,
                        ),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Color(0xFF2E7D32),
                              Color(0xFF388E3C),
                              Color(0xFF4CAF50),
                            ],
                            stops: [0.0, 0.5, 1.0],
                          ),
                          borderRadius: BorderRadius.circular(28.0),
                          boxShadow: [
                            BoxShadow(
                              color: Color(0x15000000),
                              blurRadius: 25.0,
                              offset: Offset(0.0, 12.0),
                            ),
                            BoxShadow(
                              color: Color(0xFF2E7D32).withOpacity(0.15),
                              blurRadius: 35.0,
                              offset: Offset(0.0, 18.0),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(24.0),
                          child: Row(
                            children: [
                              Container(
                                padding: EdgeInsets.all(16.0),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(16.0),
                                  border: Border.all(
                                    color: Colors.white.withOpacity(0.25),
                                    width: 1.0,
                                  ),
                                ),
                                child: Icon(
                                  Icons.account_balance_wallet_rounded,
                                  color: Colors.white,
                                  size: 28.0,
                                ),
                              ),
                              SizedBox(width: 20.0),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Contract Payments',
                                      style: GoogleFonts.interTight(
                                        fontSize: 24.0,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.white,
                                        letterSpacing: -0.5,
                                        height: 1.1,
                                      ),
                                    ),
                                    SizedBox(height: 6.0),
                                    Text(
                                      'Manage and pay your cemetery contracts',
                                      style: GoogleFonts.inter(
                                        fontSize: 14.0,
                                        color: Colors.white.withOpacity(0.9),
                                        fontWeight: FontWeight.w400,
                                        height: 1.3,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      
                      // Search Field
                      Container(
                        width: double.infinity,
                        margin: EdgeInsetsDirectional.fromSTEB(
                          isMobileWidth(context) ? 16.0 : 24.0,
                          20.0,
                          isMobileWidth(context) ? 16.0 : 24.0,
                          isMobileWidth(context) ? 12.0 : 16.0,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20.0),
                          boxShadow: [
                            BoxShadow(
                              color: Color(0x0A000000),
                              blurRadius: 15.0,
                              offset: Offset(0.0, 6.0),
                            ),
                          ],
                        ),
                        child: TextFormField(
                          controller: _searchController,
                          obscureText: false,
                          decoration: InputDecoration(
                            hintText: 'Search by deceased name, applicant name, or contract ID...',
                            hintStyle: GoogleFonts.inter(
                              fontSize: 15.0,
                              color: Color(0xFF9E9E9E),
                              fontWeight: FontWeight.w400,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Color(0xFFE8F5E8),
                                width: 1.5,
                              ),
                              borderRadius: BorderRadius.circular(20.0),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Color(0xFF2E7D32),
                                width: 2.0,
                              ),
                              borderRadius: BorderRadius.circular(20.0),
                            ),
                            filled: true,
                            fillColor: Colors.white,
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 20.0,
                              vertical: 16.0,
                            ),
                            prefixIcon: Container(
                              margin: EdgeInsets.all(10.0),
                              padding: EdgeInsets.all(6.0),
                              decoration: BoxDecoration(
                                color: Color(0xFF2E7D32).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              child: Icon(
                                Icons.search_rounded,
                                color: Color(0xFF2E7D32),
                                size: 18.0,
                              ),
                            ),
                            suffixIcon: _searchQuery.isNotEmpty
                              ? Container(
                                  margin: EdgeInsets.all(6.0),
                                  child: Material(
                                    color: Colors.transparent,
                                    child: InkWell(
                                      borderRadius: BorderRadius.circular(10.0),
                                      onTap: () {
                                        _searchController.clear();
                                      },
                                      child: Container(
                                        padding: EdgeInsets.all(6.0),
                                        decoration: BoxDecoration(
                                          color: Color(0xFF757575).withOpacity(0.1),
                                          borderRadius: BorderRadius.circular(10.0),
                                        ),
                                        child: Icon(
                                          Icons.clear_rounded,
                                          color: Color(0xFF757575),
                                          size: 16.0,
                                        ),
                                      ),
                                    ),
                                  ),
                                )
                              : null,
                          ),
                          style: GoogleFonts.inter(
                            fontSize: 15.0,
                            color: Color(0xFF424242),
                            fontWeight: FontWeight.w500,
                          ),
                          cursorColor: Color(0xFF2E7D32),
                          maxLines: 1,
                        ),
                      ),
                      
                      // Contracts List
                      Expanded(
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                            isMobileWidth(context) ? 16.0 : 24.0,
                            0.0,
                            isMobileWidth(context) ? 16.0 : 24.0,
                            isMobileWidth(context) ? 16.0 : 24.0,
                          ),
                          child: Builder(
                            builder: (context) {
                              if (filteredData.isEmpty) {
                                return Center(
                                  child: Container(
                                    padding: EdgeInsets.all(32.0),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(24.0),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Color(0x15000000),
                                          blurRadius: 20.0,
                                          offset: Offset(0.0, 8.0),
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
                                            Icons.description_rounded,
                                            size: 48.0,
                                            color: Color(0xFF1B5E20),
                                          ),
                                        ),
                                        SizedBox(height: 24.0),
                                        Text(
                                          _searchQuery.isNotEmpty ? 'No Results Found' : 'No Contracts Found',
                                          style: GoogleFonts.interTight(
                                            fontSize: 20.0,
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xFF1B5E20),
                                          ),
                                        ),
                                        SizedBox(height: 8.0),
                                        Text(
                                          _searchQuery.isNotEmpty 
                                            ? 'No contracts match your search for "$_searchQuery"'
                                            : 'You don\'t have any cemetery contracts yet',
                                          style: GoogleFonts.inter(
                                            fontSize: 14.0,
                                            color: Color(0xFF757575),
                                            fontWeight: FontWeight.w400,
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                        SizedBox(height: 24.0),
                                        ElevatedButton(
                                          onPressed: () {
                                            context.pop();
                                          },
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Color(0xFF1B5E20),
                                            foregroundColor: Colors.white,
                                            elevation: 0.0,
                                            shadowColor: Colors.transparent,
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(12.0),
                                            ),
                                            padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Icon(
                                                Icons.arrow_back_rounded,
                                                size: 18.0,
                                              ),
                                              SizedBox(width: 8.0),
                                              Text(
                                                'Go Back',
                                                style: GoogleFonts.inter(
                                                  fontSize: 14.0,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              }

                              return ListView.builder(
                                padding: EdgeInsets.zero,
                                scrollDirection: Axis.vertical,
                                physics: BouncingScrollPhysics(),
                                itemCount: filteredData.length,
                                itemBuilder: (context, contractIndex) {
                                  final contractData = filteredData[contractIndex];
                                  final deceasedRecord = contractData['deceasedRecord'] as RegisteredDeceasedUserRecord;
                                  final contract = contractData['contract'] as ContractRecord;
                                  return AnimatedContainer(
                                    duration: Duration(milliseconds: 300),
                                    curve: Curves.easeInOut,
                                    margin: EdgeInsets.only(bottom: 16.0),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(20.0),
                                      border: Border.all(
                                        color: contract.balance == 0 
                                          ? Color(0xFFE8F5E8)
                                          : DateTime.now().isAfter(deceasedRecord.deceasedDateOfExpiration!)
                                            ? Color(0xFFFFEBEE)
                                            : Color(0xFFE3F2FD),
                                        width: 1.0,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: contract.balance == 0 
                                            ? Color(0xFF2E7D32).withOpacity(0.06)
                                            : DateTime.now().isAfter(deceasedRecord.deceasedDateOfExpiration!)
                                              ? Color(0xFFD32F2F).withOpacity(0.06)
                                              : Color(0xFF1976D2).withOpacity(0.06),
                                          blurRadius: 20.0,
                                          offset: Offset(0.0, 8.0),
                                        ),
                                        BoxShadow(
                                          color: Color(0x08000000),
                                          blurRadius: 12.0,
                                          offset: Offset(0.0, 4.0),
                                        ),
                                      ],
                                    ),
                                    child: Column(
                                      children: [
                                        // Status Bar
                                        Container(
                                          width: double.infinity,
                                          padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 14.0),
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              begin: Alignment.centerLeft,
                                              end: Alignment.centerRight,
                                              colors: contract.balance == 0 
                                                ? [Color(0xFFE8F5E8), Color(0xFFF1F8F1)]
                                                : DateTime.now().isAfter(deceasedRecord.deceasedDateOfExpiration!)
                                                  ? [Color(0xFFFFEBEE), Color(0xFFFFF5F5)]
                                                  : [Color(0xFFE3F2FD), Color(0xFFF5F9FF)],
                                            ),
                                            borderRadius: BorderRadius.only(
                                              topLeft: Radius.circular(20.0),
                                              topRight: Radius.circular(20.0),
                                            ),
                                          ),
                                          child: Row(
                                            children: [
                                              Container(
                                                padding: EdgeInsets.all(6.0),
                                                decoration: BoxDecoration(
                                                  color: contract.balance == 0 
                                                    ? Color(0xFF2E7D32).withOpacity(0.1)
                                                    : DateTime.now().isAfter(deceasedRecord.deceasedDateOfExpiration!)
                                                      ? Color(0xFFD32F2F).withOpacity(0.1)
                                                      : Color(0xFF1976D2).withOpacity(0.1),
                                                  borderRadius: BorderRadius.circular(10.0),
                                                ),
                                                child: Icon(
                                                  contract.balance == 0 
                                                    ? Icons.check_circle_rounded
                                                    : DateTime.now().isAfter(deceasedRecord.deceasedDateOfExpiration!)
                                                      ? Icons.error_rounded
                                                      : Icons.info_rounded,
                                                  size: 18.0,
                                                  color: contract.balance == 0 
                                                    ? Color(0xFF2E7D32)
                                                    : DateTime.now().isAfter(deceasedRecord.deceasedDateOfExpiration!)
                                                      ? Color(0xFFD32F2F)
                                                      : Color(0xFF1976D2),
                                                ),
                                              ),
                                              SizedBox(width: 10.0),
                                              Expanded(
                                                child: Text(
                                                  contract.balance == 0 
                                                    ? 'Eligible for Renewal'
                                                    : DateTime.now().isAfter(deceasedRecord.deceasedDateOfExpiration!)
                                                      ? 'Contract Expired'
                                                      : 'Active Contract',
                                                  style: GoogleFonts.inter(
                                                    fontSize: 14.0,
                                                    fontWeight: FontWeight.w600,
                                                    color: contract.balance == 0 
                                                      ? Color(0xFF2E7D32)
                                                      : DateTime.now().isAfter(deceasedRecord.deceasedDateOfExpiration!)
                                                        ? Color(0xFFD32F2F)
                                                        : Color(0xFF1976D2),
                                                    letterSpacing: 0.1,
                                                  ),
                                                ),
                                              ),
                                              if (contract.balance == 0)
                                                Container(
                                                  padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
                                                  decoration: BoxDecoration(
                                                    gradient: LinearGradient(
                                                      colors: [Color(0xFF2E7D32), Color(0xFF4CAF50)],
                                                    ),
                                                    borderRadius: BorderRadius.circular(12.0),
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: Color(0xFF2E7D32).withOpacity(0.2),
                                                        blurRadius: 3.0,
                                                        offset: Offset(0.0, 1.0),
                                                      ),
                                                    ],
                                                  ),
                                                  child: Text(
                                                    '₱0',
                                                    style: GoogleFonts.inter(
                                                      fontSize: 11.0,
                                                      fontWeight: FontWeight.w600,
                                                      color: Colors.white,
                                                      letterSpacing: 0.3,
                                                    ),
                                                  ),
                                                ),
                                            ],
                                          ),
                                        ),
                                        
                                        // Info Message for 0 Balance Renewal
                                        if (contract.balance == 0)
                                          Container(
                                            width: double.infinity,
                                            margin: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
                                            padding: EdgeInsets.all(14.0),
                                            decoration: BoxDecoration(
                                              gradient: LinearGradient(
                                                colors: [Color(0xFFF1F8F1), Color(0xFFE8F5E8)],
                                              ),
                                              borderRadius: BorderRadius.circular(10.0),
                                              border: Border.all(
                                                color: Color(0xFFC8E6C9),
                                                width: 1.0,
                                              ),
                                            ),
                                            child: Row(
                                              children: [
                                                Container(
                                                  padding: EdgeInsets.all(5.0),
                                                  decoration: BoxDecoration(
                                                    color: Color(0xFF2E7D32).withOpacity(0.1),
                                                    borderRadius: BorderRadius.circular(6.0),
                                                  ),
                                                  child: Icon(
                                                    Icons.info_outline_rounded,
                                                    size: 16.0,
                                                    color: Color(0xFF2E7D32),
                                                  ),
                                                ),
                                                SizedBox(width: 10.0),
                                                Expanded(
                                                  child: Text(
                                                    'Eligible for renewal - no outstanding balance',
                                                    style: GoogleFonts.inter(
                                                      fontSize: 12.0,
                                                      color: Color(0xFF2E7D32),
                                                      fontWeight: FontWeight.w500,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),

                                        // Expiration Message for Expired Contracts
                                        if (DateTime.now().isAfter(deceasedRecord.deceasedDateOfExpiration!))
                                          Container(
                                            width: double.infinity,
                                            margin: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
                                            padding: EdgeInsets.all(14.0),
                                            decoration: BoxDecoration(
                                              gradient: LinearGradient(
                                                colors: [Color(0xFFFFEBEE), Color(0xFFFFCDD2)],
                                              ),
                                              borderRadius: BorderRadius.circular(10.0),
                                              border: Border.all(
                                                color: Color(0xFFFFCDD2),
                                                width: 1.0,
                                              ),
                                            ),
                                            child: Row(
                                              children: [
                                                Container(
                                                  padding: EdgeInsets.all(5.0),
                                                  decoration: BoxDecoration(
                                                    color: Color(0xFFD32F2F).withOpacity(0.1),
                                                    borderRadius: BorderRadius.circular(6.0),
                                                  ),
                                                  child: Icon(
                                                    Icons.error_outline_rounded,
                                                    size: 16.0,
                                                    color: Color(0xFFD32F2F),
                                                  ),
                                                ),
                                                SizedBox(width: 10.0),
                                                Expanded(
                                                  child: Text(
                                                    'Contract expired - visit Baliwag Municipal to renew',
                                                    style: GoogleFonts.inter(
                                                      fontSize: 12.0,
                                                      color: Color(0xFFD32F2F),
                                                      fontWeight: FontWeight.w500,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        
                                        // Contract Details
                                        Padding(
                                          padding: EdgeInsets.all(24.0),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Expanded(
                                                child: Column(
                                                  mainAxisSize: MainAxisSize.min,
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    // Contract ID Row
                                                    Container(
                                                      margin: EdgeInsets.only(bottom: 12.0),
                                                      padding: EdgeInsets.all(12.0),
                                                      decoration: BoxDecoration(
                                                        gradient: LinearGradient(
                                                          colors: [Color(0xFFF8F9FA), Color(0xFFF1F8F1)],
                                                        ),
                                                        borderRadius: BorderRadius.circular(10.0),
                                                        border: Border.all(
                                                          color: Color(0xFFE8F5E8),
                                                          width: 1.0,
                                                        ),
                                                      ),
                                                      child: Row(
                                                        children: [
                                                          Container(
                                                            padding: EdgeInsets.all(6.0),
                                                            decoration: BoxDecoration(
                                                              color: Color(0xFF2E7D32).withOpacity(0.1),
                                                              borderRadius: BorderRadius.circular(8.0),
                                                            ),
                                                            child: Icon(
                                                              Icons.fingerprint_rounded,
                                                              size: 14.0,
                                                              color: Color(0xFF2E7D32),
                                                            ),
                                                          ),
                                                          SizedBox(width: 10.0),
                                                          Expanded(
                                                            child: Column(
                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                              children: [
                                                                Text(
                                                                  'Contract ID',
                                                                  style: GoogleFonts.inter(
                                                                    fontSize: 11.0,
                                                                    color: Color(0xFF757575),
                                                                    fontWeight: FontWeight.w500,
                                                                    letterSpacing: 0.3,
                                                                  ),
                                                                ),
                                                                Text(
                                                                  contract.reference.id,
                                                                  style: GoogleFonts.inter(
                                                                    fontSize: 14.0,
                                                                    fontWeight: FontWeight.w600,
                                                                    color: Color(0xFF2E7D32),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    
                                                    // Applicant Row
                                                    Container(
                                                      margin: EdgeInsets.only(bottom: 12.0),
                                                      padding: EdgeInsets.all(12.0),
                                                      decoration: BoxDecoration(
                                                        gradient: LinearGradient(
                                                          colors: [Color(0xFFF8F9FA), Color(0xFFF1F8F1)],
                                                        ),
                                                        borderRadius: BorderRadius.circular(10.0),
                                                        border: Border.all(
                                                          color: Color(0xFFE8F5E8),
                                                          width: 1.0,
                                                        ),
                                                      ),
                                                      child: Row(
                                                        children: [
                                                          Container(
                                                            padding: EdgeInsets.all(6.0),
                                                            decoration: BoxDecoration(
                                                              color: Color(0xFF2E7D32).withOpacity(0.1),
                                                              borderRadius: BorderRadius.circular(8.0),
                                                            ),
                                                            child: Icon(
                                                              Icons.person_outline_rounded,
                                                              size: 14.0,
                                                              color: Color(0xFF2E7D32),
                                                            ),
                                                          ),
                                                          SizedBox(width: 10.0),
                                                          Expanded(
                                                            child: Column(
                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                              children: [
                                                                Text(
                                                                  'Applicant',
                                                                  style: GoogleFonts.inter(
                                                                    fontSize: 11.0,
                                                                    color: Color(0xFF757575),
                                                                    fontWeight: FontWeight.w500,
                                                                    letterSpacing: 0.3,
                                                                  ),
                                                                ),
                                                                Text(
                                                                  deceasedRecord.applicants,
                                                                  style: GoogleFonts.inter(
                                                                    fontSize: 14.0,
                                                                    fontWeight: FontWeight.w600,
                                                                    color: Color(0xFF2E7D32),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    
                                                    // Deceased Row
                                                    Container(
                                                      margin: EdgeInsets.only(bottom: 12.0),
                                                      padding: EdgeInsets.all(12.0),
                                                      decoration: BoxDecoration(
                                                        gradient: LinearGradient(
                                                          colors: [Color(0xFFF8F9FA), Color(0xFFF1F8F1)],
                                                        ),
                                                        borderRadius: BorderRadius.circular(10.0),
                                                        border: Border.all(
                                                          color: Color(0xFFE8F5E8),
                                                          width: 1.0,
                                                        ),
                                                      ),
                                                      child: Row(
                                                        children: [
                                                          Container(
                                                            padding: EdgeInsets.all(6.0),
                                                            decoration: BoxDecoration(
                                                              color: Color(0xFF2E7D32).withOpacity(0.1),
                                                              borderRadius: BorderRadius.circular(8.0),
                                                            ),
                                                            child: Icon(
                                                              Icons.person_off_rounded,
                                                              size: 14.0,
                                                              color: Color(0xFF2E7D32),
                                                            ),
                                                          ),
                                                          SizedBox(width: 10.0),
                                                          Expanded(
                                                            child: Column(
                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                              children: [
                                                                Text(
                                                                  'Deceased',
                                                                  style: GoogleFonts.inter(
                                                                    fontSize: 11.0,
                                                                    color: Color(0xFF757575),
                                                                    fontWeight: FontWeight.w500,
                                                                    letterSpacing: 0.3,
                                                                  ),
                                                                ),
                                                                Text(
                                                                  deceasedRecord.registeredDeceased,
                                                                  style: GoogleFonts.inter(
                                                                    fontSize: 14.0,
                                                                    fontWeight: FontWeight.w600,
                                                                    color: Color(0xFF2E7D32),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    
                                                    // Date of Death Row
                                                    Container(
                                                      margin: EdgeInsets.only(bottom: 12.0),
                                                      padding: EdgeInsets.all(12.0),
                                                      decoration: BoxDecoration(
                                                        gradient: LinearGradient(
                                                          colors: [Color(0xFFF8F9FA), Color(0xFFF1F8F1)],
                                                        ),
                                                        borderRadius: BorderRadius.circular(10.0),
                                                        border: Border.all(
                                                          color: Color(0xFFE8F5E8),
                                                          width: 1.0,
                                                        ),
                                                      ),
                                                      child: Row(
                                                        children: [
                                                          Container(
                                                            padding: EdgeInsets.all(6.0),
                                                            decoration: BoxDecoration(
                                                              color: Color(0xFF2E7D32).withOpacity(0.1),
                                                              borderRadius: BorderRadius.circular(8.0),
                                                            ),
                                                            child: Icon(
                                                              Icons.calendar_today_rounded,
                                                              size: 14.0,
                                                              color: Color(0xFF2E7D32),
                                                            ),
                                                          ),
                                                          SizedBox(width: 10.0),
                                                          Expanded(
                                                            child: Column(
                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                              children: [
                                                                Text(
                                                                  'Date of Death',
                                                                  style: GoogleFonts.inter(
                                                                    fontSize: 11.0,
                                                                    color: Color(0xFF757575),
                                                                    fontWeight: FontWeight.w500,
                                                                    letterSpacing: 0.3,
                                                                  ),
                                                                ),
                                                                Text(
                                                                  valueOrDefault<String>(
                                                                    dateTimeFormat(
                                                                        "yMMMd",
                                                                        deceasedRecord.deceasedDateOfDeath),
                                                                    'N/A',
                                                                  ),
                                                                  style: GoogleFonts.inter(
                                                                    fontSize: 14.0,
                                                                    fontWeight: FontWeight.w600,
                                                                    color: Color(0xFF2E7D32),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    
                                                    // Date of Expiration Row
                                                    Container(
                                                      margin: EdgeInsets.only(bottom: 12.0),
                                                      padding: EdgeInsets.all(12.0),
                                                      decoration: BoxDecoration(
                                                        gradient: LinearGradient(
                                                          colors: DateTime.now().isAfter(deceasedRecord.deceasedDateOfExpiration!)
                                                            ? [Color(0xFFFFF5F5), Color(0xFFFFEBEE)]
                                                            : [Color(0xFFF8F9FA), Color(0xFFF1F8F1)],
                                                        ),
                                                        borderRadius: BorderRadius.circular(10.0),
                                                        border: Border.all(
                                                          color: DateTime.now().isAfter(deceasedRecord.deceasedDateOfExpiration!)
                                                            ? Color(0xFFFFCDD2)
                                                            : Color(0xFFE8F5E8),
                                                          width: 1.0,
                                                        ),
                                                      ),
                                                      child: Row(
                                                        children: [
                                                          Container(
                                                            padding: EdgeInsets.all(6.0),
                                                            decoration: BoxDecoration(
                                                              color: DateTime.now().isAfter(deceasedRecord.deceasedDateOfExpiration!)
                                                                ? Color(0xFFD32F2F).withOpacity(0.1)
                                                                : Color(0xFF2E7D32).withOpacity(0.1),
                                                              borderRadius: BorderRadius.circular(8.0),
                                                            ),
                                                            child: Icon(
                                                              Icons.schedule_rounded,
                                                              size: 14.0,
                                                              color: DateTime.now().isAfter(deceasedRecord.deceasedDateOfExpiration!)
                                                                ? Color(0xFFD32F2F)
                                                                : Color(0xFF2E7D32),
                                                            ),
                                                          ),
                                                          SizedBox(width: 10.0),
                                                          Expanded(
                                                            child: Column(
                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                              children: [
                                                                Text(
                                                                  'Contract Expires',
                                                                  style: GoogleFonts.inter(
                                                                    fontSize: 11.0,
                                                                    color: Color(0xFF757575),
                                                                    fontWeight: FontWeight.w500,
                                                                    letterSpacing: 0.3,
                                                                  ),
                                                                ),
                                                                Text(
                                                                  valueOrDefault<String>(
                                                                    dateTimeFormat(
                                                                        "yMMMd",
                                                                        deceasedRecord.deceasedDateOfExpiration),
                                                                    'N/A',
                                                                  ),
                                                                  style: GoogleFonts.inter(
                                                                    fontSize: 14.0,
                                                                    fontWeight: FontWeight.w600,
                                                                    color: DateTime.now().isAfter(deceasedRecord.deceasedDateOfExpiration!)
                                                                      ? Color(0xFFD32F2F)
                                                                      : Color(0xFF2E7D32),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    
                                                    // Balance Row
                                                    Container(
                                                      margin: EdgeInsets.only(bottom: 0.0),
                                                      padding: EdgeInsets.all(12.0),
                                                      decoration: BoxDecoration(
                                                        gradient: LinearGradient(
                                                          colors: contract.balance == 0 
                                                            ? [Color(0xFFF8F9FA), Color(0xFFF1F8F1)]
                                                            : [Color(0xFFFFF5F5), Color(0xFFFFEBEE)],
                                                        ),
                                                        borderRadius: BorderRadius.circular(10.0),
                                                        border: Border.all(
                                                          color: contract.balance == 0 
                                                            ? Color(0xFFE8F5E8)
                                                            : Color(0xFFFFCDD2),
                                                          width: 1.0,
                                                        ),
                                                      ),
                                                      child: Row(
                                                        children: [
                                                          Container(
                                                            padding: EdgeInsets.all(6.0),
                                                            decoration: BoxDecoration(
                                                              color: contract.balance == 0 
                                                                ? Color(0xFF2E7D32).withOpacity(0.1)
                                                                : Color(0xFFD32F2F).withOpacity(0.1),
                                                              borderRadius: BorderRadius.circular(8.0),
                                                            ),
                                                            child: Icon(
                                                              contract.balance == 0 
                                                                ? Icons.check_circle_rounded
                                                                : Icons.account_balance_wallet_rounded,
                                                              size: 14.0,
                                                              color: contract.balance == 0 
                                                                ? Color(0xFF2E7D32)
                                                                : Color(0xFFD32F2F),
                                                            ),
                                                          ),
                                                          SizedBox(width: 10.0),
                                                          Expanded(
                                                            child: Column(
                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                              children: [
                                                                Text(
                                                                  'Balance',
                                                                  style: GoogleFonts.inter(
                                                                    fontSize: 11.0,
                                                                    color: Color(0xFF757575),
                                                                    fontWeight: FontWeight.w500,
                                                                    letterSpacing: 0.3,
                                                                  ),
                                                                ),
                                                                Text(
                                                                  '₱${contract.balance.toString()}',
                                                                  style: GoogleFonts.inter(
                                                                    fontSize: 14.0,
                                                                    fontWeight: FontWeight.w600,
                                                                    color: contract.balance == 0 
                                                                      ? Color(0xFF2E7D32)
                                                                      : Color(0xFFD32F2F),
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
                                              
                                              // Action Button - Show Pay for contracts with balance > 0, Renew for 0 balance
                                              if (!DateTime.now().isAfter(deceasedRecord.deceasedDateOfExpiration!))
                                                Container(
                                                  margin: EdgeInsets.only(left: 16.0),
                                                  child: Material(
                                                    color: Colors.transparent,
                                                    child: InkWell(
                                                      borderRadius: BorderRadius.circular(16.0),
                                                      onTap: () async {
                                                        // Different action based on balance
                                                        if (contract.balance > 0) {
                                                          // Payment flow for contracts with balance
                                                          var confirmDialogResponse = await showDialog<bool>(
                                                            context: context,
                                                            builder: (alertDialogContext) {
                                                              return WebViewAware(
                                                                child: AlertDialog(
                                                                  shape: RoundedRectangleBorder(
                                                                    borderRadius: BorderRadius.circular(16.0),
                                                                  ),
                                                                  title: Row(
                                                                    children: [
                                                                      Icon(
                                                                        Icons.payment_rounded,
                                                                        size: 20.0,
                                                                        color: Color(0xFF1B5E20),
                                                                      ),
                                                                      SizedBox(width: 12.0),
                                                                      Text(
                                                                        'Balance Payment',
                                                                        style: GoogleFonts.inter(
                                                                          fontSize: 18.0,
                                                                          fontWeight: FontWeight.w600,
                                                                          color: Color(0xFF1B5E20),
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                  content: Text(
                                                                    'Would you like to proceed with payment for this contract?',
                                                                    style: GoogleFonts.inter(
                                                                      fontSize: 14.0,
                                                                      color: Color(0xFF424242),
                                                                      fontWeight: FontWeight.w400,
                                                                    ),
                                                                  ),
                                                                  actions: [
                                                                    TextButton(
                                                                      onPressed: () => Navigator.pop(alertDialogContext, false),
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
                                                                      onPressed: () => Navigator.pop(alertDialogContext, true),
                                                                      style: ElevatedButton.styleFrom(
                                                                        backgroundColor: Color(0xFF1B5E20),
                                                                        foregroundColor: Colors.white,
                                                                        elevation: 0.0,
                                                                        shadowColor: Colors.transparent,
                                                                        shape: RoundedRectangleBorder(
                                                                          borderRadius: BorderRadius.circular(12.0),
                                                                        ),
                                                                      ),
                                                                      child: Text(
                                                                        'Pay',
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
                                                          ) ?? false;
                                                          
                                                          if (confirmDialogResponse) {
                                                            await AuditTrailService().logPaymentAction('PAYMENT_INITIATED', 
                                                              details: 'User initiated payment for contract ${deceasedRecord.contractID}',
                                                              contractId: deceasedRecord.contractID,
                                                              amount: contract.balance.toDouble()
                                                            );
                                                            print('DEBUG PAY DECEASE:');
                                                            print('deceasedRecord.contractID: ${deceasedRecord.contractID}');
                                                            print('deceasedRecord.registeredDeceased: ${deceasedRecord.registeredDeceased}');
                                                            
                                                            Navigator.push(
                                                              context,
                                                              MaterialPageRoute(
                                                                builder: (context) => BalanceepaymentdetailsWidget(
                                                                  contractID: deceasedRecord.contractID,
                                                                  deceasedName: deceasedRecord.registeredDeceased,
                                                                ),
                                                              ),
                                                            );
                                                          }
                        } else {
                          // Renewal flow for contracts with 0 balance
                          // Calculate renewal fee: initialfee * 5 years
                          double renewalFee = contract.initialfee * 5.0;
                          
                          await AuditTrailService().logPaymentAction('RENEWAL_INITIATED', 
                            details: 'User initiated renewal for contract ${deceasedRecord.contractID} - Fee: ₱${renewalFee.toStringAsFixed(2)}',
                            contractId: deceasedRecord.contractID,
                            amount: renewalFee
                          );
                          
                          // Navigate directly to renewal payment page
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => RenewallpaymentdetailsWidget(
                                contractID: deceasedRecord.contractID,
                                initialFee: contract.initialfee,
                              ),
                            ),
                          );
                                                        }
                                                      },
                                                      child: AnimatedContainer(
                                                        duration: Duration(milliseconds: 200),
                                                        padding: EdgeInsets.all(16.0),
                                                        decoration: BoxDecoration(
                                                          gradient: LinearGradient(
                                                            begin: Alignment.topLeft,
                                                            end: Alignment.bottomRight,
                                                            colors: contract.balance > 0 ? [
                                                              Color(0xFF2E7D32),
                                                              Color(0xFF388E3C),
                                                              Color(0xFF4CAF50),
                                                            ] : [
                                                              Color(0xFF1976D2),
                                                              Color(0xFF2196F3),
                                                              Color(0xFF42A5F5),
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
                                                            BoxShadow(
                                                              color: (contract.balance > 0 ? Color(0xFF2E7D32) : Color(0xFF1976D2)).withOpacity(0.2),
                                                              blurRadius: 16.0,
                                                              offset: Offset(0.0, 8.0),
                                                            ),
                                                          ],
                                                        ),
                                                        child: Column(
                                                          mainAxisSize: MainAxisSize.min,
                                                          children: [
                                                            Icon(
                                                              contract.balance > 0 
                                                                ? Icons.payment_rounded
                                                                : Icons.autorenew_rounded,
                                                              color: Colors.white,
                                                              size: 24.0,
                                                            ),
                                                            SizedBox(height: 4.0),
                                                            Text(
                                                              contract.balance > 0 ? 'Pay' : 'Renew',
                                                              style: GoogleFonts.inter(
                                                                fontSize: 12.0,
                                                                fontWeight: FontWeight.w600,
                                                                color: Colors.white,
                                                                letterSpacing: 0.3,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              
                                              // Show expired message instead of button for expired contracts
                                              if (DateTime.now().isAfter(deceasedRecord.deceasedDateOfExpiration!))
                                                Container(
                                                  margin: EdgeInsets.only(left: 16.0),
                                                  padding: EdgeInsets.all(16.0),
                                                  decoration: BoxDecoration(
                                                    gradient: LinearGradient(
                                                      colors: [Color(0xFFF5F5F5), Color(0xFFFAFAFA)],
                                                    ),
                                                    borderRadius: BorderRadius.circular(16.0),
                                                    border: Border.all(
                                                      color: Color(0xFFE0E0E0),
                                                      width: 1.0,
                                                    ),
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: Color(0x08000000),
                                                        blurRadius: 8.0,
                                                        offset: Offset(0.0, 3.0),
                                                      ),
                                                    ],
                                                  ),
                                                  child: Column(
                                                    mainAxisSize: MainAxisSize.min,
                                                    children: [
                                                      Container(
                                                        padding: EdgeInsets.all(6.0),
                                                        decoration: BoxDecoration(
                                                          color: Color(0xFF9E9E9E).withOpacity(0.1),
                                                          borderRadius: BorderRadius.circular(10.0),
                                                        ),
                                                        child: Icon(
                                                          Icons.block_rounded,
                                                          color: Color(0xFF9E9E9E),
                                                          size: 20.0,
                                                        ),
                                                      ),
                                                      SizedBox(height: 6.0),
                                                      Text(
                                                        'Expired',
                                                        style: GoogleFonts.inter(
                                                          fontSize: 12.0,
                                                          fontWeight: FontWeight.w600,
                                                          color: Color(0xFF9E9E9E),
                                                          letterSpacing: 0.3,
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
                                  );
                                },
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
