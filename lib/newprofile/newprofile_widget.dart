import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:ui';
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'newprofile_model.dart';
export 'newprofile_model.dart';

class NewprofileWidget extends StatefulWidget {
  const NewprofileWidget({
    super.key,
    required this.idDecesaed,
    required this.registeredName,
  });

  final int? idDecesaed;
  final String? registeredName;

  static String routeName = 'newprofile';
  static String routePath = '/newprofile';

  @override
  State<NewprofileWidget> createState() => _NewprofileWidgetState();
}

class _NewprofileWidgetState extends State<NewprofileWidget> {
  late NewprofileModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NewprofileModel());
    _searchController.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    setState(() {
      _searchQuery = _searchController.text.toLowerCase();
    });
  }

  List<RegisteredDeceasedUserRecord> _filterDeceasedList(List<RegisteredDeceasedUserRecord> deceasedList) {
    if (_searchQuery.isEmpty) {
      return deceasedList;
    }

    return deceasedList.where((deceased) {
      final applicantName = deceased.applicants.toLowerCase();
      final deceasedName = deceased.registeredDeceased.toLowerCase();
      
      return applicantName.contains(_searchQuery) || deceasedName.contains(_searchQuery);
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
    return StreamBuilder<List<RegisteredDeceasedUserRecord>>(
      stream: queryRegisteredDeceasedUserRecord(
        queryBuilder: (registeredDeceasedUserRecord) =>
            registeredDeceasedUserRecord.where(Filter.or(
          Filter(
            'userID',
            isEqualTo: currentUserReference?.id,
          ),
          Filter(
            'regisEmail',
            arrayContains: currentUserEmail,
          ),
        )),
      ),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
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
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    child: Icon(
                      Icons.person_rounded,
                      size: 40.0,
                      color: Color(0xFF1B5E20),
                    ),
                  ),
                  SizedBox(height: 24.0),
                  Text(
                    'Loading Profile...',
                    style: GoogleFonts.inter(
                      fontSize: 20.0,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1B5E20),
                    ),
                  ),
                  SizedBox(height: 8.0),
                  Text(
                    'Please wait while we fetch your information',
                    style: GoogleFonts.inter(
                      fontSize: 16.0,
                      color: Color(0xFF757575),
                    ),
                  ),
                ],
              ),
            ),
          );
        }
        List<RegisteredDeceasedUserRecord>
            newprofileRegisteredDeceasedUserRecordList = snapshot.data!;

        return Scaffold(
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
                  shadowColor: Color(0x0A000000),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(20.0),
                      bottomRight: Radius.circular(20.0),
                    ),
                  ),
                  leading: Container(
                    margin: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 0.0, 0.0),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16.0),
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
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
                  title: Text(
                    'Profile',
                    style: GoogleFonts.interTight(
                      fontSize: 24.0,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1B5E20),
                    ),
                  ),
                  actions: [
                    Container(
                      margin: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 16.0, 0.0),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16.0),
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          GoRouter.of(context).prepareAuthEvent();
                          await authManager.signOut();
                          GoRouter.of(context).clearRedirectLocation();

                          context.goNamedAuth(EmeWidget.routeName, context.mounted);
                        },
                        child: Padding(
                          padding: EdgeInsets.all(12.0),
                          child: Icon(
                            Icons.logout_rounded,
                            color: Color(0xFFD32F2F),
                            size: 24.0,
                          ),
                        ),
                      ),
                    ),
                  ],
                  centerTitle: false,
                  toolbarHeight: 80.0,
                )
              : null,
          body: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // Profile Header
                Container(
                  width: double.infinity,
                  margin: EdgeInsetsDirectional.fromSTEB(24.0, 20.0, 24.0, 0.0),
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
                  child: Padding(
                    padding: EdgeInsets.all(MediaQuery.of(context).size.width < 400 ? 20.0 : 24.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Flexible(
                          child: Container(
                            width: MediaQuery.of(context).size.width < 400 ? 60.0 : 80.0,
                            height: MediaQuery.of(context).size.width < 400 ? 60.0 : 80.0,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20.0),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.3),
                              width: 1.5,
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(4.0),
                            child: AuthUserStreamWidget(
                              builder: (context) => ClipRRect(
                                borderRadius: BorderRadius.circular(20.0),
                                child: Image.network(
                                  currentUserPhoto,
                                  width: 100.0,
                                  height: 100.0,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.3),
                                        borderRadius: BorderRadius.circular(20.0),
                                ),
                                      child: Icon(
                                        Icons.person_rounded,
                                        size: 50.0,
                                        color: Colors.white,
                              ),
                                    );
                                  },
                            ),
                          ),
                                                    ),
                          ),
                        ),
                        ),
                        SizedBox(width: 20.0),
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AuthUserStreamWidget(
                                builder: (context) => Text(
                                  valueOrDefault(currentUserDocument?.fullname, 'User Name'),
                                  style: GoogleFonts.interTight(
                                    fontSize: 22.0,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                    letterSpacing: -0.5,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              SizedBox(height: 6.0),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(16.0),
                                ),
                                child: Text(
                                  currentUserEmail,
                                  style: GoogleFonts.inter(
                                    fontSize: 14.0,
                                    color: Colors.white.withOpacity(0.9),
                                    fontWeight: FontWeight.w500,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                
                // Quick Actions Section
                Container(
                  width: double.infinity,
                  margin: EdgeInsetsDirectional.fromSTEB(24.0, 20.0, 24.0, 0.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Quick Actions',
                        style: GoogleFonts.interTight(
                          fontSize: 20.0,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1B5E20),
                          letterSpacing: -0.3,
                        ),
                      ),
                      SizedBox(height: 16.0),
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16.0),
                          boxShadow: [
                            BoxShadow(
                              color: Color(0x08000000),
                              blurRadius: 12.0,
                              offset: Offset(0.0, 6.0),
                            ),
                          ],
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(16.0),
                            onTap: () async {
                              final fullName = valueOrDefault(currentUserDocument?.fullname, 'Visitor');
                              final success = await _model.generateQRCode(fullName);
                              setState(() {});
                              if (!success || _model.generatedQRData == null || _model.generatedQRData!.isEmpty) {
                                final message = _model.lastError ?? 'Failed to generate QR code. Please try again.';
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      message,
                                      style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w500),
                                    ),
                                    backgroundColor: Color(0xFFD32F2F),
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                                return;
                              }

                              await showDialog(
                                context: context,
                                builder: (ctx) {
                                  return AlertDialog(
                                    title: Text(
                                      'Visitor QR Code',
                                      style: GoogleFonts.inter(
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF1B5E20),
                                      ),
                                    ),
                                    content: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          'Name: $fullName',
                                          style: GoogleFonts.inter(fontSize: 14.0, color: Color(0xFF424242)),
                                        ),
                                        SizedBox(height: 8.0),
                                        Text(
                                          'Contact: ${currentUserDocument?.phoneNumber ?? 'Not provided'}',
                                          style: GoogleFonts.inter(fontSize: 14.0, color: Color(0xFF424242)),
                                        ),
                                        SizedBox(height: 12.0),
                                        Container(
                                          width: 200.0,
                                          height: 200.0,
                                          padding: EdgeInsets.all(16.0),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(12.0),
                                            border: Border.all(color: Color(0xFFE0E0E0)),
                                          ),
                                          child: _model.generatedQRData != null && _model.generatedQRData!.isNotEmpty
                                              ? QrImageView(
                                                  data: _model.generatedQRData!,
                                                  version: QrVersions.auto,
                                                  size: 168.0,
                                                  backgroundColor: Colors.white,
                                                )
                                              : SizedBox.shrink(),
                                        ),
                                      ],
                                    ),
                                    actions: [
                                      ElevatedButton(
                                        onPressed: () => Navigator.of(ctx).pop(),
                                        style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF1B5E20), foregroundColor: Colors.white),
                                        child: Text('Close', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
                                      ),
                                    ],
                                  );
                                },
                              );
                            },
                            child: Padding(
                              padding: EdgeInsets.all(20.0),
                              child: Row(
                                children: [
                                  Container(
                                    width: 56.0,
                                    height: 56.0,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                          Color(0xFF2E7D32),
                                          Color(0xFF4CAF50),
                                        ],
                                      ),
                                      borderRadius: BorderRadius.circular(14.0),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Color(0xFF2E7D32).withOpacity(0.3),
                                          blurRadius: 8.0,
                                          offset: Offset(0.0, 4.0),
                                        ),
                                      ],
                                    ),
                                    child: Icon(
                                      Icons.qr_code_2_rounded,
                                      color: Colors.white,
                                      size: 28.0,
                                    ),
                                  ),
                                  SizedBox(width: 16.0),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Generate Visitor QR',
                                          style: GoogleFonts.interTight(
                                            fontSize: 18.0,
                                            fontWeight: FontWeight.w700,
                                            color: Color(0xFF1B5E20),
                                            letterSpacing: -0.3,
                                          ),
                                        ),
                                        SizedBox(height: 4.0),
                                        Text(
                                          'Create a QR code with your profile info',
                                          style: GoogleFonts.inter(
                                            fontSize: 14.0,
                                            color: Color(0xFF757575),
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding: EdgeInsets.all(8.0),
                                    decoration: BoxDecoration(
                                      color: Color(0xFFE8F5E8),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    child: Icon(
                                      Icons.arrow_forward_ios_rounded,
                                      color: Color(0xFF2E7D32),
                                      size: 16.0,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Account Settings Section
                Container(
                  width: double.infinity,
                  margin: EdgeInsetsDirectional.fromSTEB(24.0, 16.0, 24.0, 0.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16.0),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x08000000),
                        blurRadius: 12.0,
                        offset: Offset(0.0, 6.0),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.all(10.0),
                              decoration: BoxDecoration(
                                color: Color(0xFFE8F5E8),
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              child: Icon(
                                Icons.settings_rounded,
                                color: Color(0xFF2E7D32),
                                size: 20.0,
                              ),
                            ),
                            SizedBox(width: 12.0),
                            Expanded(
                              child: Text(
                                'Account Settings',
                                style: GoogleFonts.interTight(
                                  fontSize: 18.0,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF2E7D32),
                                  letterSpacing: -0.3,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 20.0),
                        _buildSettingsItem(
                          context,
                          'Edit Profile',
                          'Modify your personal information',
                          Icons.edit_rounded,
                          () => context.goNamed(ProfileWidget.routeName),
                        ),
                        SizedBox(height: 16.0),
                        // _buildSettingsItem(
                        //   context,
                        //   'Add Beneficiary',
                        //   'Add someone as a beneficiary to your contracts',
                        //   Icons.person_add_rounded,
                        //   () async {
                        //     // Open the BeneficiaryAddWidget as a full page
                        //     if (newprofileRegisteredDeceasedUserRecordList.isNotEmpty) {
                        //       final firstContract = newprofileRegisteredDeceasedUserRecordList.first;
                        //       await showModalBottomSheet(
                        //         isScrollControlled: true,
                        //         backgroundColor: Colors.transparent,
                        //         enableDrag: false,
                        //         context: context,
                        //         builder: (context) {
                        //           return WebViewAware(
                        //             child: Padding(
                        //               padding: MediaQuery.viewInsetsOf(context),
                        //               child: BeneficiaryAddWidget(
                        //                 contractID: firstContract.contractID ?? 0,
                        //                 ref: firstContract.reference,
                        //               ),
                        //             ),
                        //           );
                        //         },
                        //       ).then((value) => safeSetState(() {}));
                        //     } else {
                        //       // If no contracts, show a message
                        //       ScaffoldMessenger.of(context).showSnackBar(
                        //         SnackBar(
                        //           content: Text(
                        //             'You need to have a contract first to add beneficiaries',
                        //             style: GoogleFonts.inter(
                        //               color: Colors.white,
                        //           ),
                        //         ),
                        //               backgroundColor: Color(0xFFD32F2F),
                        //               behavior: SnackBarBehavior.floating,
                        //               shape: RoundedRectangleBorder(
                        //                 borderRadius: BorderRadius.circular(12.0),
                        //               ),
                        //             ),
                        //           );
                        //         }
                        //       },
                        //     ),
                        //   ),
                      ],
                    ),
                  ),
                ),

                // Logout Button - REMOVED (now in app bar)

                // Registered Deceased Section
                Container(
                  width: double.infinity,
                  margin: EdgeInsetsDirectional.fromSTEB(24.0, 16.0, 24.0, 0.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16.0),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x08000000),
                        blurRadius: 12.0,
                        offset: Offset(0.0, 6.0),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.all(10.0),
                              decoration: BoxDecoration(
                                color: Color(0xFFE8F5E8),
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              child: Icon(
                                Icons.person_rounded,
                                color: Color(0xFF2E7D32),
                                size: 20.0,
                              ),
                            ),
                            SizedBox(width: 12.0),
                            Expanded(
                              child: Text(
                                'List of Contracts',
                                style: GoogleFonts.interTight(
                                  fontSize: 18.0,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF2E7D32),
                                  letterSpacing: -0.3,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 20.0),
                        
                        // Search Field
                        Container(
                          width: double.infinity,
                          margin: EdgeInsets.only(bottom: 16.0),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16.0),
                            boxShadow: [
                              BoxShadow(
                                color: Color(0x06000000),
                                blurRadius: 10.0,
                                offset: Offset(0.0, 4.0),
                              ),
                            ],
                          ),
                          child: TextFormField(
                            controller: _searchController,
                            obscureText: false,
                            decoration: InputDecoration(
                              hintText: 'Search by applicant or deceased name...',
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
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Color(0xFF2E7D32),
                                  width: 2.0,
                                ),
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Color(0xFFD32F2F),
                                  width: 2.0,
                                ),
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Color(0xFFD32F2F),
                                  width: 2.0,
                                ),
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              contentPadding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
                              prefixIcon: Container(
                                margin: EdgeInsets.all(8.0),
                                padding: EdgeInsets.all(6.0),
                                decoration: BoxDecoration(
                                  color: Color(0xFF2E7D32).withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(8.0),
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
                                        borderRadius: BorderRadius.circular(8.0),
                                        onTap: () {
                                          _searchController.clear();
                                        },
                                        child: Container(
                                          padding: EdgeInsets.all(6.0),
                                          decoration: BoxDecoration(
                                            color: Color(0xFF757575).withOpacity(0.1),
                                            borderRadius: BorderRadius.circular(8.0),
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
                          ),
                        ),
                        
                        Builder(
                          builder: (context) {
                            final deceased = newprofileRegisteredDeceasedUserRecordList.toList();
                            final filteredDeceased = _filterDeceasedList(deceased);

                            if (filteredDeceased.isEmpty) {
                              return Container(
                                padding: EdgeInsets.all(40.0),
                                child: Column(
                                  children: [
                                    Container(
                                      width: 80.0,
                                      height: 80.0,
                                      decoration: BoxDecoration(
                                        color: Color(0xFFF5F5F5),
                                        borderRadius: BorderRadius.circular(20.0),
                                      ),
                                      child: Icon(
                                        Icons.person_off_rounded,
                                        size: 40.0,
                                        color: Color(0xFFBDBDBD),
                                      ),
                                    ),
                                    SizedBox(height: 16.0),
                                    Text(
                                      _searchQuery.isNotEmpty ? 'No Results Found' : 'No Registered Deceased',
                                      style: GoogleFonts.inter(
                                        fontSize: 18.0,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF757575),
                                      ),
                                    ),
                                    SizedBox(height: 8.0),
                                    Text(
                                      _searchQuery.isNotEmpty 
                                        ? 'No contracts match your search for "$_searchQuery"'
                                        : 'You haven\'t registered any deceased yet',
                                      style: GoogleFonts.inter(
                                        fontSize: 14.0,
                                        color: Color(0xFFBDBDBD),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }

                            return ListView.builder(
                              padding: EdgeInsets.zero,
                              shrinkWrap: true,
                              scrollDirection: Axis.vertical,
                              itemCount: filteredDeceased.length,
                              itemBuilder: (context, deceasedIndex) {
                                final deceasedItem = filteredDeceased[deceasedIndex];
                                return Container(
                                  margin: EdgeInsets.only(bottom: 12.0),
                                  decoration: BoxDecoration(
                                    color: Color(0xFFF8F9FA),
                                    borderRadius: BorderRadius.circular(12.0),
                                    border: Border.all(
                                      color: Color(0xFFE8F5E8),
                                      width: 1.0,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Color(0x04000000),
                                        blurRadius: 8.0,
                                        offset: Offset(0.0, 3.0),
                                      ),
                                    ],
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.all(16.0),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        FutureBuilder<String>(
                                          future: _getContractDocumentId(deceasedItem.contractID),
                                          builder: (context, snapshot) {
                                            if (snapshot.connectionState == ConnectionState.waiting) {
                                              return _buildInfoRow('Contract ID:', 'Loading...');
                                            }
                                            return _buildInfoRow('Contract ID:', snapshot.data ?? 'N/A');
                                          },
                                        ),
                                        SizedBox(height: 12.0),
                                        _buildInfoRow('Name of Deceased:', deceasedItem.registeredDeceased),
                                        SizedBox(height: 12.0),
                                        _buildInfoRow('Date of Death:', 
                                          dateTimeFormat("yMMMd", deceasedItem.deceasedDateOfDeath)),
                                        SizedBox(height: 12.0),
                                        _buildInfoRow('Contract Expires:', 
                                          dateTimeFormat("yMMMd", deceasedItem.deceasedDateOfExpiration)),
                                        SizedBox(height: 12.0),
                                        _buildInfoRow('Applicant:', deceasedItem.applicants),
                                        SizedBox(height: 20.0),
                                        // Action buttons row
                                        Row(
                                          children: [
                                            // View Details Button
                                            Flexible(
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  color: Color(0xFF2E7D32),
                                                  borderRadius: BorderRadius.circular(12.0),
                                                ),
                                                child: InkWell(
                                                  borderRadius: BorderRadius.circular(12.0),
                                                  onTap: () async {
                                                    // Fetch contract details
                                                    final contractQuery = await queryContractRecordOnce(
                                                      queryBuilder: (contractRecord) => contractRecord
                                                          .where('contractID', isEqualTo: deceasedItem.contractID),
                                                      singleRecord: true,
                                                    ).then((s) => s.firstOrNull);
                                                    
                                                    if (contractQuery != null && context.mounted) {
                                                      await showDialog(
                                                        context: context,
                                                        builder: (dialogContext) {
                                                          return _buildContractDetailsDialog(dialogContext, contractQuery, deceasedItem);
                                                        },
                                                      );
                                                    }
                                                  },
                                                  child: Padding(
                                                    padding: EdgeInsets.symmetric(
                                                      horizontal: 16.0,
                                                      vertical: 12.0,
                                                    ),
                                                    child: Row(
                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                      mainAxisSize: MainAxisSize.min,
                                                      children: [
                                                        Icon(
                                                          Icons.visibility_rounded,
                                                          color: Colors.white,
                                                          size: 18.0,
                                                        ),
                                                        SizedBox(width: 5.0),
                                                        Text(
                                                          '',
                                                          style: GoogleFonts.inter(
                                                            fontSize: 13.0,
                                                            fontWeight: FontWeight.w600,
                                                            color: Colors.white,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            SizedBox(width: 12.0),
                                            // Delete/Remove Button
                                            Flexible(
                                              child: Container(
                                              decoration: BoxDecoration(
                                                color: Color(0xFFD32F2F),
                                                borderRadius: BorderRadius.circular(12.0),
                                              ),
                                              child: InkWell(
                                                borderRadius: BorderRadius.circular(12.0),
                                                onTap: () async {
                                                  // Show confirmation dialog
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
                                                                  Icons.delete_forever_rounded,
                                                                  color: Color(0xFFD32F2F),
                                                                  size: 20.0,
                                                                ),
                                                              ),
                                                              SizedBox(width: 12.0),
                                                              Text(
                                                                'Remove Deceased',
                                                                style: GoogleFonts.interTight(
                                                                  fontSize: 18.0,
                                                                  fontWeight: FontWeight.w600,
                                                                  color: Color(0xFF1B5E20),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          content: Text(
                                                            'Are you sure you want to remove ${deceasedItem.registeredDeceased} from your registered list? This action cannot be undone.',
                                                            style: GoogleFonts.inter(
                                                              fontSize: 14.0,
                                                              color: Color(0xFF424242),
                                                            ),
                                                          ),
                                                          actions: [
                                                            TextButton(
                                                              onPressed: () => Navigator.pop(alertDialogContext, false),
                                                              child: Text(
                                                                'Cancel',
                                                                style: GoogleFonts.inter(
                                                                  color: Color(0xFF757575),
                                                                  fontWeight: FontWeight.w500,
                                                                ),
                                                              ),
                                                            ),
                                                            ElevatedButton(
                                                              onPressed: () => Navigator.pop(alertDialogContext, true),
                                                style: ElevatedButton.styleFrom(
                                                                backgroundColor: Color(0xFFD32F2F),
                                                  foregroundColor: Colors.white,
                                                                elevation: 0.0,
                                                  shape: RoundedRectangleBorder(
                                                                  borderRadius: BorderRadius.circular(12.0),
                                                  ),
                                                ),
                                                child: Text(
                                                                'Remove',
                                                  style: GoogleFonts.inter(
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
                                                    try {
                                                                                                            // First, find and update the contract in the contracts collection
                                                      // We need to query by contractID to find the correct contract document
                                                                                                            print('Attempting to update contract with ID: ${deceasedItem.contractID}');
                                                      print('Deceased item contractID: ${deceasedItem.contractID}');
                                                      print('Deceased item reference: ${deceasedItem.reference.path}');
                                                    
                                                      // Query the contract collection (singular) by contractID
                                                      var contractsQuery = await FirebaseFirestore.instance
                                                          .collection('contract')
                                                          .where('contractID', isEqualTo: deceasedItem.contractID)
                                                          .get();
                                                      
                                                      print('Contract collection query result: ${contractsQuery.docs.length} documents found');
                                                      
                                                      // If no results, try searching by different field names
                                                      if (contractsQuery.docs.isEmpty) {
                                                        contractsQuery = await FirebaseFirestore.instance
                                                            .collection('contract')
                                                            .where('id', isEqualTo: deceasedItem.contractID)
                                                            .get();
                                                        print('Searching by "id" field: ${contractsQuery.docs.length} documents found');
                                                      }
                                                      
                                                      // If still no results, try searching by contractidString
                                                      if (contractsQuery.docs.isEmpty) {
                                                        contractsQuery = await FirebaseFirestore.instance
                                                            .collection('contract')
                                                            .where('contractidString', isEqualTo: deceasedItem.contractID.toString())
                                                            .get();
                                                        print('Searching by "contractidString" field: ${contractsQuery.docs.length} documents found');
                                                      }
                                                      
                                                      print('Final query result: ${contractsQuery.docs.length} documents found');
                                                      print('Contract ID being searched: ${deceasedItem.contractID}');
                                                    
                                                      if (contractsQuery.docs.isNotEmpty) {
                                                        final contractDoc = contractsQuery.docs.first;
                                                        print('Contract document found: ${contractDoc.id}');
                                                        
                                                        // Update the contract's registered field to 'no'
                                                        final contractData = contractDoc.data();
                                                        print('Available fields in contract: ${contractData.keys.toList()}');
                                                        print('Contract data before update: $contractData');
                                                        
                                                        // Note: Not updating the registered field - leaving it blank as requested
                                                        print('Contract found but not updating registered field - leaving it blank');
                                                      } else {
                                                        print('No contract found with contractID: ${deceasedItem.contractID}');
                                                        // Show warning to user that contract was not found
                                                        ScaffoldMessenger.of(context).showSnackBar(
                                                          SnackBar(
                                                            content: Text(
                                                              'Warning: Contract ${deceasedItem.contractID} not found. Deceased removed but contract status may not be updated.',
                                                              style: GoogleFonts.inter(
                                                                color: Colors.white,
                                                              ),
                                                            ),
                                                            backgroundColor: Color(0xFFFF9800),
                                                            behavior: SnackBarBehavior.floating,
                                                            shape: RoundedRectangleBorder(
                                                              borderRadius: BorderRadius.circular(12.0),
                                                            ),
                                                          ),
                                                        );
                                                      }
                                                      
                                                      // Now remove the deceased record from registeredDeceasedUser table
                                                      await deceasedItem.reference.delete();
                                                      
                                                      // Show success message
                                                      ScaffoldMessenger.of(context).showSnackBar(
                                                        SnackBar(
                                                          content: Text(
                                                            '${deceasedItem.registeredDeceased} has been removed from your registered contracts.',
                                                            style: GoogleFonts.inter(
                                                              color: Colors.white,
                                                            ),
                                                          ),
                                                          backgroundColor: Color(0xFF4CAF50),
                                                          behavior: SnackBarBehavior.floating,
                                                          shape: RoundedRectangleBorder(
                                                            borderRadius: BorderRadius.circular(12.0),
                                                          ),
                                                        ),
                                                      );
                                                      
                                                      // Refresh the state
                                                      safeSetState(() {});
                                                    } catch (e) {
                                                      print('Error updating contract: $e');
                                                      // Show error message with more details for debugging
                                                      ScaffoldMessenger.of(context).showSnackBar(
                                                        SnackBar(
                                                          content: Text(
                                                            'Failed to remove deceased: ${e.toString()}',
                                                            style: GoogleFonts.inter(
                                                              color: Colors.white,
                                                            ),
                                                          ),
                                                          backgroundColor: Color(0xFFD32F2F),
                                                          behavior: SnackBarBehavior.floating,
                                                          shape: RoundedRectangleBorder(
                                                            borderRadius: BorderRadius.circular(12.0),
                                                          ),
                                                        ),
                                                      );
                                                    }
                                                  }
                                                },
                                                child: Padding(
                                                  padding: EdgeInsets.all(12.0),
                                                  child: Icon(
                                                    Icons.delete_forever_rounded,
                                                    
                                                    color: Colors.white,
                                                    size: 20.0,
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
                                );
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),

                // Beneficiaries Section - COMMENTED OUT
                // Padding(
                //   padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 24.0),
                //   child: StreamBuilder<List<RegisteredDeceasedUserRecord>>(
                //     stream: queryRegisteredDeceasedUserRecord(
                //       queryBuilder: (registeredDeceasedUserRecord) =>
                //           registeredDeceasedUserRecord
                //               .where('add', isEqualTo: 'beneficiary')
                //               .where('userID', isEqualTo: currentUserReference?.id),
                //     ),
                //     builder: (context, snapshot) {
                //       if (!snapshot.hasData) {
                //         return Container(
                //           width: double.infinity,
                //           margin: EdgeInsetsDirectional.fromSTEB(24.0, 20.0, 24.0, 0.0),
                //           padding: EdgeInsets.all(40.0),
                //           decoration: BoxDecoration(
                //             color: Colors.white,
                //             borderRadius: BorderRadius.circular(20.0),
                //             boxShadow: [
                //               BoxShadow(
                //                 color: Color(0x0A000000),
                //                 blurRadius: 16.0,
                //                 offset: Offset(0.0, 8.0),
                //               ),
                //             ],
                //           ),
                //           child: Center(
                //             child: Column(
                //               children: [
                //                 Container(
                //                   width: 60.0,
                //                   height: 60.0,
                //                   decoration: BoxDecoration(
                //                     color: Color(0xFFE8F5E8),
                //                     borderRadius: BorderRadius.circular(16.0),
                //                   ),
                //                   child: Icon(
                //                     Icons.person_search_rounded,
                //                     size: 30.0,
                //                     color: Color(0xFF1B5E20),
                //                   ),
                //                 ),
                //                 SizedBox(height: 16.0),
                //                 Text(
                //                   'Loading Beneficiaries...',
                //                   style: GoogleFonts.inter(
                //                     fontSize: 18.0,
                //                     fontWeight: FontWeight.w600,
                //                     color: Color(0xFF1B5E20),
                //                   ),
                //                 ),
                //               ],
                //             ),
                //           ),
                //         );
                //       }
                //       List<RegisteredDeceasedUserRecord> containerRegisteredDeceasedUserRecordList = snapshot.data!;

                //       return Container(
                //         width: double.infinity,
                //         margin: EdgeInsetsDirectional.fromSTEB(24.0, 20.0, 24.0, 0.0),
                //         decoration: BoxDecoration(
                //           color: Colors.white,
                //           borderRadius: BorderRadius.circular(20.0),
                //           boxShadow: [
                //             BoxShadow(
                //               color: Color(0x0A000000),
                //               blurRadius: 16.0,
                //               offset: Offset(0.0, 8.0),
                //             ),
                //           ],
                //         ),
                //         child: Padding(
                //           padding: EdgeInsets.all(28.0),
                //           child: Column(
                //             crossAxisAlignment: CrossAxisAlignment.start,
                //             children: [
                //               Row(
                //                 children: [
                //                   Container(
                //                     padding: EdgeInsets.all(12.0),
                //                     decoration: BoxDecoration(
                //                       color: Color(0xFFE8F5E8),
                //                       borderRadius: BorderRadius.circular(12.0),
                //                     ),
                //                     child: Icon(
                //                       Icons.group_rounded,
                //                       color: Color(0xFF1B5E20),
                //                       size: 24.0,
                //                     ),
                //                   ),
                //                   SizedBox(width: 16.0),
                //                   Text(
                //                     'List of Beneficiaries',
                //                     style: GoogleFonts.interTight(
                //                       fontSize: 22.0,
                //                       fontWeight: FontWeight.w700,
                //                       color: Color(0xFF1B5E20),
                //                     ),
                //                   ),
                //                 ],
                //               ),
                //               SizedBox(height: 24.0),
                //               Builder(
                //                 builder: (context) {
                //                   final beneficiaries = containerRegisteredDeceasedUserRecordList.toList();

                //                   if (beneficiaries.isEmpty) {
                //                     return Container(
                //                       padding: EdgeInsets.all(40.0),
                //                       child: Column(
                //                         children: [
                //                           Container(
                //                             width: 80.0,
                //                             height: 80.0,
                //                             decoration: BoxDecoration(
                //                               color: Color(0xFFF5F5F5),
                //                               borderRadius: BorderRadius.circular(20.0),
                //                             ),
                //                             child: Icon(
                //                               Icons.group_off_rounded,
                //                               size: 40.0,
                //                               color: Color(0xFFBDBDBD),
                //                           ),
                //                         ),
                //                         SizedBox(height: 16.0),
                //                         Text(
                //                           'No Beneficiaries',
                //                           style: GoogleFonts.inter(
                //                             fontSize: 18.0,
                //                             fontWeight: FontWeight.w600,
                //                             color: Color(0xFF757575),
                //                           ),
                //                         ),
                //                         SizedBox(height: 8.0),
                //                         Text(
                //                           'You haven\'t added any beneficiaries yet',
                //                           style: GoogleFonts.inter(
                //                             fontSize: 14.0,
                //                             color: Color(0xFFBDBDBD),
                //                           ),
                //                         ),
                //                       ],
                //                     ),
                //                   );
                //                 }

                //                 return ListView.builder(
                //                   padding: EdgeInsets.zero,
                //                   shrinkWrap: true,
                //                   scrollDirection: Axis.vertical,
                //                   itemCount: beneficiaries.length,
                //                   itemBuilder: (context, beneficiariesIndex) {
                //                     final beneficiariesItem = beneficiaries[beneficiariesIndex];
                //                     return Container(
                //                       margin: EdgeInsets.only(bottom: 16.0),
                //                       decoration: BoxDecoration(
                //                         color: Color(0xFFF8F9FA),
                //                         borderRadius: BorderRadius.circular(16.0),
                //                         border: Border.all(
                //                           color: Color(0xFFE8F5E8),
                //                           width: 1.0,
                //                       ),
                //                     ),
                //                     child: Padding(
                //                       padding: EdgeInsets.all(20.0),
                //                       child: Column(
                //                         crossAxisAlignment: CrossAxisAlignment.start,
                //                         children: [
                //                           _buildInfoRow('Name of Beneficiary:', 
                //                             beneficiariesItem.regisEmail.lastOrNull ?? 'N/A'),
                //                           SizedBox(height: 12.0),
                //                           _buildInfoRow('Email:', 
                //                             beneficiariesItem.regisEmail.lastOrNull ?? 'N/A'),
                //                           SizedBox(height: 12.0),
                //                           _buildInfoRow('Paying for:', 
                //                             beneficiariesItem.registeredDeceased ?? 'N/A'),
                //                           SizedBox(height: 12.0),
                //                           _buildInfoRow('Contract ID:', 
                //                             beneficiariesItem.contractID?.toString() ?? 'N/A'),
                //                           SizedBox(height: 20.0),
                //                           Row(
                //                             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                //                             children: [
                //                               // View Contract Button
                //                               Expanded(
                //                                 child: ElevatedButton(
                //                                   onPressed: () async {
                //                                     // Navigate to contract details or payment page
                //                                     context.pushNamed(
                //                                       'PayDeceaseWidget',
                //                                       queryParameters: {
                //                                         'contractID': beneficiariesItem.contractID?.toString(),
                //                                       },
                //                                     );
                //                                   },
                //                                   style: ElevatedButton.styleFrom(
                //                                     backgroundColor: Color(0xFF1B5E20),
                //                                     foregroundColor: Colors.white,
                //                                     elevation: 0.0,
                //                                     shadowColor: Colors.transparent,
                //                                     padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                //                                     shape: RoundedRectangleBorder(
                //                                       borderRadius: BorderRadius.circular(12.0),
                //                                     ),
                //                                   ),
                //                                   child: Row(
                //                                     mainAxisAlignment: MainAxisAlignment.center,
                //                                     children: [
                //                                       Icon(
                //                                         Icons.payment_rounded,
                //                                         size: 18.0,
                //                                       ),
                //                                       SizedBox(width: 8.0),
                //                                       Text(
                //                                         'Pay Contract',
                //                                         style: GoogleFonts.inter(
                //                                           fontSize: 12.0,
                //                                           fontWeight: FontWeight.w600,
                //                                         ),
                //                                       ),
                //                                     ],
                //                                   ),
                //                                 ),
                //                               ),
                //                               SizedBox(width: 12.0),
                //                               // Remove Button
                //                               Expanded(
                //                                 child: ElevatedButton(
                //                                   onPressed: () async {
                //                                     var confirmDialogResponse = await showDialog<bool>(
                //                                       context: context,
                //                                       builder: (alertDialogContext) {
                //                                         return WebViewAware(
                //                                           child: AlertDialog(
                //                                             shape: RoundedRectangleBorder(
                //                                               borderRadius: BorderRadius.circular(20.0),
                //                                             ),
                //                                             title: Row(
                //                                               children: [
                //                                                 Container(
                //                                                   padding: EdgeInsets.all(8.0),
                //                                                   decoration: BoxDecoration(
                //                                                     color: Color(0xFFE8F5E8),
                //                                                     borderRadius: BorderRadius.circular(8.0),
                //                                                   ),
                //                                                   child: Icon(
                //                                                     Icons.person_remove_rounded,
                //                                                     color: Color(0xFFD32F2F),
                //                                                     size: 24.0,
                //                                                   ),
                //                                                 ),
                //                                                 SizedBox(width: 16.0),
                //                                                 Text(
                //                                                   'Remove Beneficiary',
                //                                                   style: GoogleFonts.interTight(
                //                                                     fontWeight: FontWeight.w700,
                //                                                     color: Color(0xFF1B5E20),
                //                                                     fontSize: 20.0,
                //                                                   ),
                //                                                 ),
                //                                               ],
                //                                             ),
                //                                             content: Text(
                //                                               'Are you sure you want to remove this beneficiary? This action cannot be undone.',
                //                                               style: GoogleFonts.inter(
                //                                                 color: Color(0xFF424242),
                //                                                 fontSize: 16.0,
                //                                                 height: 1.5,
                //                                               ),
                //                                             ),
                //                                             actions: [
                //                                               TextButton(
                //                                                 onPressed: () => Navigator.pop(alertDialogContext, false),
                //                                                 child: Text(
                //                                                   'Cancel',
                //                                                   style: GoogleFonts.inter(
                //                                                     color: Color(0xFF757575),
                //                                                     fontWeight: FontWeight.w600,
                //                                                   ),
                //                                                 ),
                //                                               ),
                //                                               ElevatedButton(
                //                                                 onPressed: () => Navigator.pop(alertDialogContext, true),
                //                                                 style: ElevatedButton.styleFrom(
                //                                                   backgroundColor: Color(0xFFD32F2F),
                //                                                   foregroundColor: Colors.white,
                //                                                   elevation: 0.0,
                //                                                   shadowColor: Colors.transparent,
                //                                                   shape: RoundedRectangleBorder(
                //                                                     borderRadius: BorderRadius.circular(12.0),
                //                                                   ),
                //                                                   padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
                //                                                 ),
                //                                                 child: Text(
                //                                                   'Remove',
                //                                                   style: GoogleFonts.inter(
                //                                                     fontWeight: FontWeight.w600,
                //                                                   ),
                //                                                 ),
                //                                               ),
                //                                             ],
                //                                           ),
                //                                         );
                //                                       },
                //                                     ) ?? false;
                //                                     if (confirmDialogResponse) {
                //                                       // Remove beneficiary from the list
                //                                       await beneficiariesItem.reference.update({
                //                                         ...mapToFirestore(
                //                                           {
                //                                             'regisEmail': FieldValue.arrayRemove([
                //                                               beneficiariesItem.regisEmail.lastOrNull
                //                                             ]),
                //                                             'regisFullName': FieldValue.arrayRemove([
                //                                               beneficiariesItem.regisEmail.lastOrNull
                //                                             ]),
                //                                           },
                //                                         ),
                //                                       );
                                                          
                //                                       // If no more beneficiaries, reset the add field
                //                                       final currentData = await beneficiariesItem.reference.get();
                //                                       final currentEmails = (currentData.data() as Map<String, dynamic>?)?['regisEmail'] as List<dynamic>? ?? [];
                //                                       if (currentEmails.isEmpty) {
                //                                         await beneficiariesItem.reference.update({
                //                                           'add': '',
                //                                         });
                //                                       }
                //                                     }
                //                                   },
                //                                   style: ElevatedButton.styleFrom(
                //                                     backgroundColor: Color(0xFFD32F2F),
                //                                     foregroundColor: Colors.white,
                //                                     elevation: 0.0,
                //                                     shadowColor: Colors.transparent,
                //                                     padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                //                                     shape: RoundedRectangleBorder(
                //                                       borderRadius: BorderRadius.circular(12.0),
                //                                     ),
                //                                   ),
                //                                   child: Row(
                //                                     mainAxisAlignment: MainAxisAlignment.center,
                //                                     children: [
                //                                       Icon(
                //                                         Icons.person_remove_rounded,
                //                                         size: 18.0,
                //                                       ),
                //                                       SizedBox(width: 8.0),
                //                                       Text(
                //                                         'Remove',
                //                                         style: GoogleFonts.inter(
                //                                           fontSize: 12.0,
                //                                           fontWeight: FontWeight.w600,
                //                                         ),
                //                                       ),
                //                                     ],
                //                                   ),
                //                                 ),
                //                               ),
                //                             ],
                //                           ),
                //                         ],
                //                       ),
                //                     ),
                //                   );
                //                 },
                //               );
                //             },
                //           ),
                //         ],
                //       ),
                //     ),
                //   );
                // },
                // ),
                // ),
                // ),

                // Beneficiary Access Section (for users who are beneficiaries)
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 24.0),
                  child: StreamBuilder<List<RegisteredDeceasedUserRecord>>(
                    stream: queryRegisteredDeceasedUserRecord(
                      queryBuilder: (registeredDeceasedUserRecord) =>
                          registeredDeceasedUserRecord
                              .where('add', isEqualTo: 'beneficiary')
                              .where('regisEmail', arrayContains: currentUserEmail),
                    ),
                    builder: (context, snapshot) {
                      if (!snapshot.hasData || snapshot.data!.isEmpty) {
                        return SizedBox.shrink(); // Don't show if user is not a beneficiary
                      }

                      List<RegisteredDeceasedUserRecord> beneficiaryContracts = snapshot.data!;

                      return Container(
                        width: double.infinity,
                        margin: EdgeInsetsDirectional.fromSTEB(24.0, 20.0, 24.0, 0.0),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20.0),
                          boxShadow: [
                            BoxShadow(
                              color: Color(0x0A000000),
                              blurRadius: 16.0,
                              offset: Offset(0.0, 8.0),
                ),
              ],
            ),
                        child: Padding(
                          padding: EdgeInsets.all(28.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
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
                                  Expanded(
                                    child: Text(
                                      'My Beneficiary Contracts',
                                      style: GoogleFonts.interTight(
                                        fontSize: 22.0,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFF1B5E20),
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 16.0),
                              Text(
                                'You have access to ${beneficiaryContracts.length} contract${beneficiaryContracts.length == 1 ? '' : 's'} as a beneficiary',
                                style: GoogleFonts.inter(
                                  fontSize: 16.0,
                                  color: Color(0xFF757575),
                                ),
                              ),
                              SizedBox(height: 24.0),
                              Container(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () async {
                                    context.pushNamed(
                                      'BeneficiaryContracts',
                                      queryParameters: {
                                        'beneficiaryEmail': currentUserEmail,
                                      },
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Color(0xFF1B5E20),
                                    foregroundColor: Colors.white,
                                    elevation: 0.0,
                                    shadowColor: Colors.transparent,
                                    padding: EdgeInsets.symmetric(vertical: 18.0),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16.0),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.description_rounded,
                                        size: 20.0,
                                      ),
                                      SizedBox(width: 12.0),
                                      Text(
                                        'View My Contracts',
                                        style: GoogleFonts.inter(
                                          fontSize: 16.0,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSettingsItem(BuildContext context, String title, String subtitle, IconData icon, VoidCallback onTap) {
    return InkWell(
      borderRadius: BorderRadius.circular(12.0),
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Color(0xFFF8F9FA),
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: Color(0xFFE8F5E8),
            width: 1.0,
          ),
        ),
        child: Row(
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
                color: Color(0xFF2E7D32),
                size: 20.0,
              ),
            ),
            SizedBox(width: 16.0),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.inter(
                      fontSize: 15.0,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF2E7D32),
                      letterSpacing: 0.1,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 3.0),
                  Text(
                    subtitle,
                    style: GoogleFonts.inter(
                      fontSize: 13.0,
                      color: Color(0xFF757575),
                      fontWeight: FontWeight.w400,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              color: Color(0xFF757575),
              size: 16.0,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 13.0,
            fontWeight: FontWeight.w600,
            color: Color(0xFF757575),
            letterSpacing: 0.2,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: 3.0),
        Text(
          value,
          style: GoogleFonts.inter(
            fontSize: 14.0,
            fontWeight: FontWeight.w600,
            color: Color(0xFF2E7D32),
            letterSpacing: 0.1,
          ),
          maxLines: 3, // Allow up to 3 lines for long values
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  Widget _buildContractDetailsDialog(BuildContext dialogContext, ContractRecord contract, RegisteredDeceasedUserRecord deceased) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: Container(
        constraints: BoxConstraints(maxWidth: 600.0, maxHeight: 700.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Container(
              padding: EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF1B5E20), Color(0xFF2E7D32), Color(0xFF4CAF50)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20.0),
                  topRight: Radius.circular(20.0),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(10.0),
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
                  SizedBox(width: 12.0),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Contract Details',
                          style: GoogleFonts.inter(
                            fontSize: 20.0,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'ID: ${contract.reference.id}',
                          style: GoogleFonts.inter(
                            fontSize: 13.0,
                            fontWeight: FontWeight.w500,
                            color: Colors.white.withOpacity(0.9),
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.pop(dialogContext),
                  ),
                ],
              ),
            ),
            
            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Deceased Information Section
                    _buildDialogSection(
                      'Deceased Information',
                      Icons.person_outline_rounded,
                      [
                        _buildDialogDetailRow('Name of Deceased', deceased.registeredDeceased),
                        _buildDialogDetailRow('Date of Death', dateTimeFormat("yMMMd", deceased.deceasedDateOfDeath)),
                        if (contract.burialinternment.isNotEmpty)
                          _buildDialogDetailRow('Date of Burial/Internment', 
                            dateTimeFormat("yMMMd", contract.burialinternment.first)),
                      ],
                    ),
                    
                    SizedBox(height: 20.0),
                    
                    // Applicant/Lessee Information Section
                    _buildDialogSection(
                      'Applicant Information',
                      Icons.account_circle_outlined,
                      [
                        _buildDialogDetailRow('Applicant Name', deceased.applicants),
                        if (contract.applicantContactNumber.isNotEmpty)
                          _buildDialogDetailRow('Applicant Contact Number', contract.applicantContactNumber.first.toString()),
                        if (contract.applcantAddress.isNotEmpty)
                          _buildDialogDetailRow('Applicant Address', contract.applcantAddress.first),
                        _buildDialogDetailRow('Lessee', contract.leessee),
                        _buildDialogDetailRow('Contact Number', contract.leesseContactNo),
                        if (contract.latestApplicant.isNotEmpty)
                          _buildDialogDetailRow('Latest Applicant', contract.latestApplicant),
                        if (contract.latestAddress.isNotEmpty)
                          _buildDialogDetailRow('Latest Address', contract.latestAddress),
                      ],
                    ),
                    
                    SizedBox(height: 20.0),
                    
                    // Contract Information Section
                    _buildDialogSection(
                      'Contract Information',
                      Icons.article_outlined,
                      [
                        _buildDialogDetailRow('Type', contract.type),
                        _buildDialogDetailRow('Status', contract.status),
                        _buildDialogDetailRow('Contract Status', contract.contractstatus),
                        if (contract.hasDateEffective())
                          _buildDialogDetailRow('Date Effective', dateTimeFormat("yMMMd", contract.dateEffective)),
                        if (contract.hasDateIssued())
                          _buildDialogDetailRow('Date Issued', dateTimeFormat("yMMMd", contract.dateIssued)),
                        if (contract.hasDateofexpiration())
                          _buildDialogDetailRow('Date of Expiration', dateTimeFormat("yMMMd", contract.dateofexpiration)),
                        _buildDialogDetailRow('Years', _calculateYearsFromExpiration(contract).toString()),
                      ],
                    ),
                    
                    SizedBox(height: 20.0),
                    
                    // Location Information Section
                    _buildDialogSection(
                      'Location Information',
                      Icons.location_on_outlined,
                      [
                        _buildDialogDetailRow('Location', contract.location),
                      ],
                    ),
                    
                    SizedBox(height: 20.0),
                    
                    // Financial Information Section
                    _buildDialogSection(
                      'Financial Information',
                      Icons.payments_outlined,
                      [
                        _buildDialogDetailRow('Amount', '₱${contract.amount}'),
                        _buildDialogDetailRow('Initial Fee', '₱${contract.initialfee.toStringAsFixed(2)}'),
                        _buildDialogDetailRow('Balance', '₱${contract.balance}'),
                        if (contract.or.isNotEmpty)
                          _buildDialogDetailRow('OR Number', contract.or),
                      ],
                    ),
                    
                    SizedBox(height: 20.0),
                    
                    // Documents Section
                    if (contract.tin.isNotEmpty || contract.residentCert.isNotEmpty)
                      _buildDialogSection(
                        'Documents',
                        Icons.folder_outlined,
                        [
                          if (contract.tin.isNotEmpty)
                            _buildDialogDetailRow('TIN', contract.tin),
                          if (contract.residentCert.isNotEmpty)
                            _buildDialogDetailRow('Resident Certificate', contract.residentCert),
                          if (contract.placeIssued.isNotEmpty)
                            _buildDialogDetailRow('Place Issued', contract.placeIssued),
                        ],
                      ),
                  ],
                ),
              ),
            ),
            
            // Footer with action button
            Container(
              padding: EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                color: Color(0xFFF8F9FA),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20.0),
                  bottomRight: Radius.circular(20.0),
                ),
              ),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF2E7D32),
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: 14.0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'Close',
                    style: GoogleFonts.inter(
                      fontSize: 14.0,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDialogSection(String title, IconData icon, List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: Color(0xFFE8F5E8), width: 1.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(12.0),
            decoration: BoxDecoration(
              color: Color(0xFFE8F5E8),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12.0),
                topRight: Radius.circular(12.0),
              ),
            ),
            child: Row(
              children: [
                Icon(icon, color: Color(0xFF2E7D32), size: 20.0),
                SizedBox(width: 8.0),
                Text(
                  title,
                  style: GoogleFonts.inter(
                    fontSize: 15.0,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1B5E20),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: children,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDialogDetailRow(String label, String value) {
    if (value.isEmpty) return SizedBox.shrink();
    
    return Padding(
      padding: EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 13.0,
                fontWeight: FontWeight.w600,
                color: Color(0xFF757575),
              ),
            ),
          ),
          SizedBox(width: 8.0),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: GoogleFonts.inter(
                fontSize: 13.0,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1B5E20),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper method to fetch contract document ID
  Future<String> _getContractDocumentId(int contractID) async {
    try {
      var contractQuery = await FirebaseFirestore.instance
          .collection('contract')
          .where('contractID', isEqualTo: contractID)
          .limit(1)
          .get();
      
      if (contractQuery.docs.isNotEmpty) {
        return contractQuery.docs.first.id;
      }
      
      // Try alternative field names if first query fails
      contractQuery = await FirebaseFirestore.instance
          .collection('contract')
          .where('id', isEqualTo: contractID)
          .limit(1)
          .get();
      
      if (contractQuery.docs.isNotEmpty) {
        return contractQuery.docs.first.id;
      }
      
      return 'N/A';
    } catch (e) {
      print('Error fetching contract document ID: $e');
      return 'N/A';
    }
  }

  int _calculateYearsFromExpiration(ContractRecord contract) {
    if (!contract.hasDateofexpiration()) {
      return contract.years; // Fallback to stored years if no expiration date
    }
    
    final now = DateTime.now();
    final expirationDate = contract.dateofexpiration!;
    
    // Calculate the difference in years
    int years = expirationDate.year - now.year;
    
    // Adjust if the expiration date hasn't occurred yet this year
    if (expirationDate.month < now.month ||
        (expirationDate.month == now.month && expirationDate.day < now.day)) {
      years--;
    }
    
    // Return positive years remaining or 0 if expired
    return years > 0 ? years : 0;
  }
}

