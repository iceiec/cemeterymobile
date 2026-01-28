import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:ui';
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'register_deceased_model.dart';
import '../services/audit_trail_service.dart';
export 'register_deceased_model.dart';

class RegisterDeceasedWidget extends StatefulWidget {
  const RegisterDeceasedWidget({super.key});

  static String routeName = 'RegisterDeceased';
  static String routePath = '/registerDeceased';

  @override
  State<RegisterDeceasedWidget> createState() => _RegisterDeceasedWidgetState();
}

class _RegisterDeceasedWidgetState extends State<RegisterDeceasedWidget>
    with TickerProviderStateMixin {
  late RegisterDeceasedModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RegisterDeceasedModel());

    _model.textController ??= TextEditingController();
    _model.textFieldFocusNode ??= FocusNode();
    _model.textController!.addListener(_onSearchChanged);
    
    // Log registration page access
    AuditTrailService().logRegistrationAction('PAGE_ACCESS', details: 'User accessed contract registration page');
  }

  void _onSearchChanged() {
    setState(() {
      _model.searchQuery = _model.textController!.text.toLowerCase();
    });
    
    // Log search action
    if (_model.searchQuery.isNotEmpty) {
      AuditTrailService().logRegistrationAction('SEARCH', details: 'User searched for: ${_model.searchQuery}');
    }
  }

  List<ContractRecord> _filterContracts(List<ContractRecord> contracts) {
    if (_model.searchQuery.isEmpty) {
      return contracts;
    }

    return contracts.where((contract) {
      final deceasedNames = contract.decFullName;
      final applicantNames = contract.applicantName;
      final documentId = contract.reference.id.toLowerCase();
      
      // Check if search query matches any deceased name
      final deceasedMatch = deceasedNames.any((name) => 
        name.toLowerCase().contains(_model.searchQuery));
      
      // Check if search query matches any applicant name  
      final applicantMatch = applicantNames.any((name) => 
        name.toLowerCase().contains(_model.searchQuery));
      
      return deceasedMatch || 
             applicantMatch ||
             documentId.contains(_model.searchQuery);
    }).toList();
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<RegisteredDeceasedUserRecord>>(
      stream: queryRegisteredDeceasedUserRecord(
        queryBuilder: (registeredDeceasedUserRecord) => registeredDeceasedUserRecord
            .where('userID', isEqualTo: currentUserReference?.id),
      ),
      builder: (context, registeredSnapshot) {
        if (!registeredSnapshot.hasData) {
          return Scaffold(
            backgroundColor: Color(0xFFF8F9FA),
            body: Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF1B5E20)),
              ),
            ),
          );
        }
        
        final registeredDeceasedList = registeredSnapshot.data!;
        final registeredDocumentIDs = registeredDeceasedList.map((record) => record.documentID).toList();
        
        return StreamBuilder<List<ContractRecord>>(
          stream: queryContractRecord(
            queryBuilder: (contractRecord) => contractRecord
                .where('dateofexpiration', isGreaterThan: Timestamp.fromDate(DateTime.now())),
          ),
          builder: (context, snapshot) {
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
                        Icons.person_add_rounded,
                        size: 48.0,
                        color: Color(0xFF1B5E20),
                      ),
                    ),
                    SizedBox(height: 24.0),
                    Text(
                      'Loading Active Contracts...',
                      style: GoogleFonts.interTight(
                        fontSize: 20.0,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1B5E20),
                      ),
                    ),
                    SizedBox(height: 8.0),
                    Text(
                      'Please wait while we fetch active contracts',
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
        List<ContractRecord> registerDeceasedContractRecordList = snapshot.data!;
        
        // Keep all contracts but mark which ones are already registered
        final allContracts = registerDeceasedContractRecordList;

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
                          'Register Contract',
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
                    margin: EdgeInsetsDirectional.fromSTEB(24.0, 20.0, 24.0, 16.0),
                    padding: EdgeInsets.all(20.0),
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
                      borderRadius: BorderRadius.circular(20.0),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x20000000),
                          blurRadius: 20.0,
                          offset: Offset(0.0, 8.0),
                        ),
                        BoxShadow(
                          color: Color(0xFF2E7D32).withOpacity(0.1),
                          blurRadius: 30.0,
                          offset: Offset(0.0, 12.0),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(12.0),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12.0),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.3),
                              width: 1.0,
                            ),
                          ),
                          child: Icon(
                            Icons.search_rounded,
                            size: 24.0,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(width: 16.0),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Register Contract',
                                style: GoogleFonts.interTight(
                                  fontSize: 20.0,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                  letterSpacing: -0.5,
                                ),
                              ),
                              SizedBox(height: 4.0),
                              Text(
                                'Register available active cemetery contracts',
                                style: GoogleFonts.inter(
                                  fontSize: 13.0,
                                  color: Colors.white.withOpacity(0.9),
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  // Search Field
                  Container(
                    width: double.infinity,
                    margin: EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 16.0),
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
                      controller: _model.textController,
                      focusNode: _model.textFieldFocusNode,
                      onChanged: (_) {
                        // Search is handled by the listener in _onSearchChanged()
                      },
                      obscureText: false,
                      decoration: InputDecoration(
                        hintText: 'Search by deceased full name, applicant name, or contract ID...',
                        hintStyle: GoogleFonts.inter(
                          fontSize: 15.0,
                          color: Color(0xFF9E9E9E),
                          fontWeight: FontWeight.w400,
                        ),
                        labelText: 'Search',
                        labelStyle: GoogleFonts.inter(
                          fontSize: 15.0,
                          color: Color(0xFF2E7D32),
                          fontWeight: FontWeight.w500,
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
                        errorBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0xFFD32F2F),
                            width: 2.0,
                          ),
                          borderRadius: BorderRadius.circular(20.0),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0xFFD32F2F),
                            width: 2.0,
                          ),
                          borderRadius: BorderRadius.circular(20.0),
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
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
                        suffixIcon: _model.searchQuery.isNotEmpty
                          ? Container(
                              margin: EdgeInsets.all(6.0),
                              child: Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(10.0),
                                  onTap: () {
                                    _model.textController!.clear();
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
                      maxLines: null,
                      validator: _model.textControllerValidator.asValidator(context),
                    ),
                  ),
                  
                  // Filter Section
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                    padding: EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12.0),
                      border: Border.all(color: Color(0xFFE8F5E8), width: 1.0),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x08000000),
                          blurRadius: 8.0,
                          offset: Offset(0.0, 4.0),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.filter_list_rounded,
                          color: Color(0xFF2E7D32),
                          size: 20.0,
                        ),
                        SizedBox(width: 12.0),
                        Text(
                          'Filter:',
                          style: GoogleFonts.inter(
                            fontSize: 14.0,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF2E7D32),
                          ),
                        ),
                        SizedBox(width: 16.0),
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 12.0),
                            decoration: BoxDecoration(
                              color: Color(0xFFF8F9FA),
                              borderRadius: BorderRadius.circular(8.0),
                              border: Border.all(color: Color(0xFFE8F5E8), width: 1.0),
                            ),
                            child: DropdownButton<String>(
                              value: _model.selectedFilter,
                              isExpanded: true,
                              underline: SizedBox(),
                              icon: Icon(Icons.arrow_drop_down, color: Color(0xFF2E7D32)),
                              style: GoogleFonts.inter(
                                fontSize: 14.0,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF2E7D32),
                              ),
                              dropdownColor: Colors.white,
                              items: [
                                DropdownMenuItem(
                                  value: 'All',
                                  child: Text('All Contracts'),
                                ),
                                DropdownMenuItem(
                                  value: 'Registered',
                                  child: Text('Registered'),
                                ),
                                DropdownMenuItem(
                                  value: 'Unregistered',
                                  child: Text('Unregistered'),
                                ),
                              ],
                              onChanged: (String? newValue) {
                                if (newValue != null) {
                                  setState(() {
                                    _model.selectedFilter = newValue;
                                  });
                                }
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  // Contracts List
                  Expanded(
                    child: Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 24.0),
                      child: Builder(
                        builder: (context) {
                          // Apply search filter first
                          final searchFilteredContracts = _filterContracts(allContracts);
                          
                          // Apply registration filter
                          final contractsList = _filterContractsByRegistration(searchFilteredContracts, registeredDocumentIDs);

                          if (contractsList.isEmpty) {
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
                                        Icons.search_off_rounded,
                                        size: 48.0,
                                        color: Color(0xFF1B5E20),
                                      ),
                                    ),
                                    SizedBox(height: 24.0),
                                    Text(
                                      _model.searchQuery.isNotEmpty ? 'No Results Found' : 'No Contracts Found',
                                      style: GoogleFonts.interTight(
                                        fontSize: 20.0,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF1B5E20),
                                      ),
                                    ),
                                    SizedBox(height: 8.0),
                                    Text(
                                      _model.searchQuery.isNotEmpty 
                                        ? 'No contracts match your search for "${_model.searchQuery}"'
                                        : 'There are no active contracts available at the moment',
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

                          return ListView.builder(
                            padding: EdgeInsets.zero,
                            scrollDirection: Axis.vertical,
                            itemCount: contractsList.length,
                            itemBuilder: (context, contractIndex) {
                              final contractItem = contractsList[contractIndex];
                              final isAlreadyRegistered = registeredDocumentIDs.contains(contractItem.reference.id);
                              return Container(
                                margin: EdgeInsets.only(bottom: 16.0),
                                decoration: BoxDecoration(
                                  color: isAlreadyRegistered ? Color(0xFFF8F9FA) : Colors.white,
                                  borderRadius: BorderRadius.circular(16.0),
                                  border: isAlreadyRegistered ? Border.all(
                                    color: Color(0xFF4CAF50),
                                    width: 1.5,
                                  ) : Border.all(
                                    color: Color(0xFFE8F5E8),
                                    width: 1.0,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: isAlreadyRegistered 
                                          ? Color(0x15000000)
                                          : Color(0x08000000),
                                      blurRadius: 16.0,
                                      offset: Offset(0.0, 6.0),
                                    ),
                                  ],
                                ),
                                child: Padding(
                                      padding: EdgeInsets.all(20.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Expanded(
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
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
                                                              valueOrDefault<String>(
                                                                contractItem.reference.id,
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
                                                              valueOrDefault<String>(
                                                                contractItem.applicantName.lastOrNull,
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
                                                              valueOrDefault<String>(
                                                                contractItem.decFullName.lastOrNull,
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
                                                                  contractItem.dateofdeath.lastOrNull ?? contractItem.dateofdeath.firstOrNull,
                                                                ),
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
                                                
                                                // Location Row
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
                                                          Icons.location_on_rounded,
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
                                                              contractItem.type == 'nitche' ? 'Nitche #' : 'Blk-Lot',
                                                              style: GoogleFonts.inter(
                                                                fontSize: 11.0,
                                                                color: Color(0xFF757575),
                                                                fontWeight: FontWeight.w500,
                                                                letterSpacing: 0.3,
                                                              ),
                                                            ),
                                                            Text(
                                                              valueOrDefault<String>(
                                                                contractItem.location.isNotEmpty 
                                                                  ? contractItem.location 
                                                                  : contractItem.tombLocation.isNotEmpty 
                                                                    ? contractItem.tombLocation 
                                                                    : contractItem.lotLoccation.isNotEmpty 
                                                                      ? contractItem.lotLoccation 
                                                                      : 'N/A',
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
                                                
                                                // Contract Type Row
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
                                                          Icons.category_rounded,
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
                                                              'Type',
                                                              style: GoogleFonts.inter(
                                                                fontSize: 11.0,
                                                                color: Color(0xFF757575),
                                                                fontWeight: FontWeight.w500,
                                                                letterSpacing: 0.3,
                                                              ),
                                                            ),
                                                            Text(
                                                              valueOrDefault<String>(
                                                                contractItem.type.toUpperCase(),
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
                                                
                                                // Registration Status Row
                                                if (isAlreadyRegistered)
                                                  Container(
                                                    margin: EdgeInsets.only(bottom: 12.0),
                                                    padding: EdgeInsets.all(12.0),
                                                    decoration: BoxDecoration(
                                                      gradient: LinearGradient(
                                                        colors: [Color(0xFFE8F5E8), Color(0xFFF1F8F1)],
                                                      ),
                                                      borderRadius: BorderRadius.circular(10.0),
                                                      border: Border.all(
                                                        color: Color(0xFF4CAF50).withOpacity(0.3),
                                                        width: 1.0,
                                                      ),
                                                    ),
                                                    child: Row(
                                                      children: [
                                                        Container(
                                                          padding: EdgeInsets.all(6.0),
                                                          decoration: BoxDecoration(
                                                            color: Color(0xFF4CAF50).withOpacity(0.1),
                                                            borderRadius: BorderRadius.circular(8.0),
                                                          ),
                                                          child: Icon(
                                                            Icons.check_circle_rounded,
                                                            size: 14.0,
                                                            color: Color(0xFF4CAF50),
                                                          ),
                                                        ),
                                                        SizedBox(width: 10.0),
                                                        Expanded(
                                                          child: Column(
                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                            children: [
                                                              Text(
                                                                'Status',
                                                                style: GoogleFonts.inter(
                                                                  fontSize: 11.0,
                                                                  color: Color(0xFF757575),
                                                                  fontWeight: FontWeight.w500,
                                                                  letterSpacing: 0.3,
                                                                ),
                                                              ),
                                                              Text(
                                                                'Already Registered',
                                                                style: GoogleFonts.inter(
                                                                  fontSize: 14.0,
                                                                  fontWeight: FontWeight.w600,
                                                                  color: Color(0xFF4CAF50),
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
                                          
                                          // Register Button
                                          Container(
                                            margin: EdgeInsets.only(left: 16.0),
                                            child: Material(
                                              color: Colors.transparent,
                                              child: InkWell(
                                                borderRadius: BorderRadius.circular(16.0),
                                                onTap: isAlreadyRegistered ? null : () async {
                                                  var confirmDialogResponse = await showDialog<bool>(
                                                    context: context,
                                                    builder: (alertDialogContext) {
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
                                                                child: Icon(
                                                                  Icons.person_add_rounded,
                                                                  size: 20.0,
                                                                  color: Color(0xFF1B5E20),
                                                                ),
                                                              ),
                                                              SizedBox(width: 12.0),
                                                              Text(
                                                                'Claim Contract',
                                                                style: GoogleFonts.inter(
                                                                  fontSize: 18.0,
                                                                  fontWeight: FontWeight.w600,
                                                                  color: Color(0xFF1B5E20),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          content: Text(
                                                            'Are you sure you want to claim this contract under your account?',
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
                                                                'Register',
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
                                                    await currentUserReference!.update({
                                                      ...mapToFirestore(
                                                        {
                                                          'registeredDeceasedID': FieldValue.arrayUnion([
                                                            contractItem.reference.id
                                                          ]),
                                                        },
                                                      ),
                                                    });

                                                    await RegisteredDeceasedUserRecord.collection.doc().set(
                                                      createRegisteredDeceasedUserRecordData(
                                                        userID: currentUserReference?.id,
                                                        registeredDeceased: contractItem.decFullName.lastOrNull,
                                                        applicants: contractItem.applicantName.lastOrNull,
                                                        contractID: contractItem.contractID,
                                                        documentID: contractItem.reference.id,
                                                        deceasedDateOfDeath: contractItem.dateofdeath.lastOrNull ?? contractItem.dateofdeath.firstOrNull,
                                                        deceasedDateOfExpiration: contractItem.dateofexpiration,
                                                      ),
                                                    );
                                                    
                                                    // Log successful registration
                                                    await AuditTrailService().logRegistrationAction('CONTRACT_REGISTERED', 
                                                      details: 'User successfully registered contract ${contractItem.contractID} for deceased ${contractItem.decFullName.lastOrNull}',
                                                      contractId: contractItem.contractID
                                                    );

                                                    // Show success dialog
                                                    await showDialog(
                                                      context: context,
                                                      barrierDismissible: false,
                                                      builder: (BuildContext dialogContext) {
                                                        return AlertDialog(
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
                                                                child: Icon(
                                                                  Icons.check_circle_rounded,
                                                                  size: 24.0,
                                                                  color: Color(0xFF4CAF50),
                                                                ),
                                                              ),
                                                              SizedBox(width: 12.0),
                                                              Text(
                                                                'Registration Successful',
                                                                style: GoogleFonts.interTight(
                                                                  fontSize: 20.0,
                                                                  fontWeight: FontWeight.w700,
                                                                  color: Color(0xFF1B5E20),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          content: Column(
                                                            mainAxisSize: MainAxisSize.min,
                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                            children: [
                                                              Text(
                                                                'The contract has been added to your account.',
                                                                style: GoogleFonts.inter(
                                                                  fontSize: 16.0,
                                                                  color: Color(0xFF424242),
                                                                  fontWeight: FontWeight.w500,
                                                                ),
                                                              ),
                                                              SizedBox(height: 16.0),
                                                              Container(
                                                                padding: EdgeInsets.all(12.0),
                                                                decoration: BoxDecoration(
                                                                  color: Color(0xFFF8F9FA),
                                                                  borderRadius: BorderRadius.circular(12.0),
                                                                  border: Border.all(
                                                                    color: Color(0xFFE0E0E0),
                                                                    width: 1.0,
                                                                  ),
                                                                ),
                                                                child: Column(
                                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                                  children: [
                                                                    Text(
                                                                      'Contract Details:',
                                                                      style: GoogleFonts.inter(
                                                                        fontSize: 14.0,
                                                                        fontWeight: FontWeight.w600,
                                                                        color: Color(0xFF1B5E20),
                                                                      ),
                                                                    ),
                                                                    SizedBox(height: 8.0),
                                                                    Text(
                                                                      'Deceased: ${contractItem.decFullName.lastOrNull ?? 'N/A'}',
                                                                      style: GoogleFonts.inter(
                                                                        fontSize: 14.0,
                                                                        color: Color(0xFF424242),
                                                                      ),
                                                                    ),
                                                                    Text(
                                                                      'Contract ID: ${contractItem.reference.id}',
                                                                      style: GoogleFonts.inter(
                                                                        fontSize: 14.0,
                                                                        color: Color(0xFF424242),
                                                                      ),
                                                                    ),
                                                                    Text(
                                                                      'Type: ${contractItem.type.toUpperCase()}',
                                                                      style: GoogleFonts.inter(
                                                                        fontSize: 14.0,
                                                                        color: Color(0xFF424242),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          actions: [
                                                            TextButton(
                                                              onPressed: () {
                                                                Navigator.of(dialogContext).pop();
                                                              },
                                                              child: Text(
                                                                'Close',
                                                                style: GoogleFonts.inter(
                                                                  fontSize: 14.0,
                                                                  fontWeight: FontWeight.w500,
                                                                  color: Color(0xFF757575),
                                                                ),
                                                              ),
                                                            ),
                                                            ElevatedButton(
                                                              onPressed: () async {
                                                                await AuditTrailService().logRegistrationAction('VIEW_PROFILE_AFTER_REGISTRATION', 
                                                                  details: 'User navigated to profile after successful contract registration'
                                                                );
                                                                Navigator.of(dialogContext).pop();
                                                                context.pushNamedAuth(
                                                                  NewprofileWidget.routeName,
                                                                  context.mounted,
                                                                  queryParameters: {
                                                                    'idDecesaed': serializeParam(
                                                                      (currentUserDocument?.registeredDeceasedID.toList() ?? []).lastOrNull,
                                                                      ParamType.int,
                                                                    ),
                                                                    'registeredName': serializeParam(
                                                                      (currentUserDocument?.registeredUser.toList() ?? []).lastOrNull,
                                                                      ParamType.String,
                                                                    ),
                                                                  }.withoutNulls,
                                                                );
                                                              },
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
                                                                'View Profile',
                                                                style: GoogleFonts.inter(
                                                                  fontSize: 14.0,
                                                                  fontWeight: FontWeight.w600,
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        );
                                                      },
                                                    );
                                                  } else {
                                                    context.safePop();
                                                  }
                                                },
                                                child: Container(
                                                  padding: EdgeInsets.all(14.0),
                                                  decoration: BoxDecoration(
                                                    gradient: isAlreadyRegistered 
                                                        ? LinearGradient(
                                                            begin: Alignment.topLeft,
                                                            end: Alignment.bottomRight,
                                                            colors: [
                                                              Color(0xFF4CAF50),
                                                              Color(0xFF66BB6A),
                                                            ],
                                                          )
                                                        : LinearGradient(
                                                            begin: Alignment.topLeft,
                                                            end: Alignment.bottomRight,
                                                            colors: [
                                                              Color(0xFF2E7D32),
                                                              Color(0xFF388E3C),
                                                              Color(0xFF4CAF50),
                                                            ],
                                                            stops: [0.0, 0.6, 1.0],
                                                          ),
                                                    borderRadius: BorderRadius.circular(16.0),
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: isAlreadyRegistered 
                                                            ? Color(0x20000000)
                                                            : Color(0x20000000),
                                                        blurRadius: 10.0,
                                                        offset: Offset(0.0, 5.0),
                                                      ),
                                                      BoxShadow(
                                                        color: isAlreadyRegistered 
                                                            ? Color(0xFF4CAF50).withOpacity(0.2)
                                                            : Color(0xFF2E7D32).withOpacity(0.2),
                                                        blurRadius: 15.0,
                                                        offset: Offset(0.0, 7.0),
                                                      ),
                                                    ],
                                                  ),
                                                  child: Icon(
                                                    isAlreadyRegistered 
                                                        ? Icons.check_circle_rounded
                                                        : Icons.check_rounded,
                                                    color: Colors.white,
                                                    size: 20.0,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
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

  List<ContractRecord> _filterContractsByRegistration(List<ContractRecord> contracts, List<String> registeredDocumentIDs) {
    switch (_model.selectedFilter) {
      case 'Registered':
        return contracts.where((contract) => registeredDocumentIDs.contains(contract.reference.id)).toList();
      case 'Unregistered':
        return contracts.where((contract) => !registeredDocumentIDs.contains(contract.reference.id)).toList();
      case 'All':
      default:
        return contracts;
    }
  }
}

