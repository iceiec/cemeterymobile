import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'beneficiary_add_model.dart';
export 'beneficiary_add_model.dart';

class BeneficiaryAddWidget extends StatefulWidget {
  const BeneficiaryAddWidget({
    super.key,
    required this.contractID,
    required this.ref,
  });

  final int? contractID;
  final DocumentReference? ref;

  @override
  State<BeneficiaryAddWidget> createState() => _BeneficiaryAddWidgetState();
}

class _BeneficiaryAddWidgetState extends State<BeneficiaryAddWidget> {
  late BeneficiaryAddModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BeneficiaryAddModel());

    _model.usernameTextController ??= TextEditingController();
    _model.usernameFocusNode ??= FocusNode();

    _model.fnameTextController ??= TextEditingController();
    _model.fnameFocusNode ??= FocusNode();

    _model.emailTextController ??= TextEditingController();
    _model.emailFocusNode ??= FocusNode();

    _model.contactTextController ??= TextEditingController();
    _model.contactFocusNode ??= FocusNode();
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(0.0),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 10.0,
          sigmaY: 8.0,
        ),
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            color: Color(0x80000000),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Align(
                alignment: AlignmentDirectional(0.0, 0.0),
                child: StreamBuilder<List<UsersRecord>>(
                  stream: queryUsersRecord(),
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
                                  Icons.person_add_rounded,
                                  size: 48.0,
                                  color: Color(0xFF1B5E20),
                                ),
                              ),
                              SizedBox(height: 24.0),
                              Text(
                                'Loading Users...',
                                style: GoogleFonts.interTight(
                                  fontSize: 20.0,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF1B5E20),
                                ),
                              ),
                              SizedBox(height: 8.0),
                              Text(
                                'Please wait while we fetch user data',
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
                    List<UsersRecord> profileCardUsersRecordList =
                        snapshot.data!;

                    return Container(
                      width: double.infinity,
                      constraints: BoxConstraints(
                        maxWidth: 500.0,
                      ),
                      margin: EdgeInsets.all(24.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 24.0,
                            color: Color(0x20000000),
                            offset: Offset(0.0, 12.0),
                          )
                        ],
                        borderRadius: BorderRadius.circular(24.0),
                        border: Border.all(
                          color: Color(0xFFE8F5E8),
                          width: 1.0,
                        ),
                      ),
                        child: Column(
                        mainAxisSize: MainAxisSize.min,
                          children: [
                          // Header Section
                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.all(24.0),
                            decoration: BoxDecoration(
                              color: Color(0xFFF8F9FA),
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(24.0),
                                topRight: Radius.circular(24.0),
                              ),
                            ),
                              child: Row(
                                children: [
                                Container(
                                  padding: EdgeInsets.all(12.0),
                                  decoration: BoxDecoration(
                                    color: Color(0xFFE8F5E8),
                                    borderRadius: BorderRadius.circular(12.0),
                                  ),
                                  child: Icon(
                                    Icons.person_add_rounded,
                                      size: 24.0,
                                    color: Color(0xFF1B5E20),
                                    ),
                                  ),
                                SizedBox(width: 16.0),
                                  Expanded(
                                      child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Add Beneficiary',
                                        style: GoogleFonts.interTight(
                                          fontSize: 20.0,
                                          fontWeight: FontWeight.w700,
                                          color: Color(0xFF1B5E20),
                                        ),
                                      ),
                                      SizedBox(height: 4.0),
                                      Text(
                                        'Contract #${widget.contractID}',
                                        style: GoogleFonts.inter(
                                          fontSize: 14.0,
                                          color: Color(0xFF757575),
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                                Container(
                                  decoration: BoxDecoration(
                                    color: Color(0xFFF5F5F5),
                                    borderRadius: BorderRadius.circular(12.0),
                                    border: Border.all(
                                      color: Color(0xFFE8F5E8),
                                      width: 1.0,
                                    ),
                                  ),
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(12.0),
                                    onTap: () async {
                                      Navigator.pop(context);
                                    },
                                    child: Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: Icon(
                                        Icons.close_rounded,
                                        color: Color(0xFF757575),
                                        size: 20.0,
                                      ),
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                            ),
                          
                          // Form Content
                                Padding(
                            padding: EdgeInsets.all(24.0),
                            child: Column(
                              children: [
                                // Note Section
                                Container(
                                    width: double.infinity,
                                  margin: EdgeInsets.only(bottom: 24.0),
                                  padding: EdgeInsets.all(16.0),
                                    decoration: BoxDecoration(
                                    color: Color(0xFFE8F5E8),
                                    borderRadius: BorderRadius.circular(16.0),
                                      border: Border.all(
                                      color: Color(0xFF1B5E20),
                                        width: 1.0,
                                      ),
                                    ),
                                      child: Row(
                                        children: [
                                      Container(
                                        padding: EdgeInsets.all(8.0),
                                        decoration: BoxDecoration(
                                          color: Color(0xFF1B5E20),
                                          borderRadius: BorderRadius.circular(8.0),
                                        ),
                                        child: Icon(
                                          Icons.info_rounded,
                                          size: 16.0,
                                          color: Colors.white,
                                        ),
                                      ),
                                      SizedBox(width: 12.0),
                                      Expanded(
                                        child: Text(
                                          'User must be registered in the system to be added as beneficiary',
                                          style: GoogleFonts.inter(
                                            fontSize: 14.0,
                                            color: Color(0xFF1B5E20),
                                            fontWeight: FontWeight.w500,
                                          ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                
                                // Form Fields
                                Column(
                                  children: [
                                    // Full Name Field
                                    Container(
                                      width: double.infinity,
                                      margin: EdgeInsets.only(bottom: 20.0),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Full Name *',
                                            style: GoogleFonts.inter(
                                              fontSize: 14.0,
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFF1B5E20),
                                            ),
                                          ),
                                          SizedBox(height: 8.0),
                                          Container(
                                    decoration: BoxDecoration(
                                              color: Color(0xFFF8F9FA),
                                              borderRadius: BorderRadius.circular(16.0),
                                      border: Border.all(
                                                color: Color(0xFFE8F5E8),
                                                width: 2.0,
                                              ),
                                            ),
                                              child: TextFormField(
                                              controller: _model.fnameTextController,
                                              focusNode: _model.fnameFocusNode,
                                                autofocus: false,
                                                obscureText: false,
                                                decoration: InputDecoration(
                                                  isDense: true,
                                                hintText: 'Enter beneficiary full name',
                                                hintStyle: GoogleFonts.inter(
                                                  color: Color(0xFF9E9E9E),
                                                  fontSize: 14.0,
                                                ),
                                                enabledBorder: OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                    color: Colors.transparent,
                                                    width: 0.0,
                                                    ),
                                                  borderRadius: BorderRadius.circular(16.0),
                                                  ),
                                                focusedBorder: OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                    color: Color(0xFF1B5E20),
                                                    width: 2.0,
                                                    ),
                                                  borderRadius: BorderRadius.circular(16.0),
                                                  ),
                                                errorBorder: OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                    color: Color(0xFFE53643),
                                                    width: 2.0,
                                                  ),
                                                  borderRadius: BorderRadius.circular(16.0),
                                                ),
                                                focusedErrorBorder: OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                    color: Color(0xFFE53643),
                                                    width: 2.0,
                                                  ),
                                                  borderRadius: BorderRadius.circular(16.0),
                                                  ),
                                                  filled: true,
                                                fillColor: Color(0xFFF8F9FA),
                                                contentPadding: EdgeInsetsDirectional.fromSTEB(20.0, 16.0, 20.0, 16.0),
                                                prefixIcon: Icon(
                                                  Icons.badge_rounded,
                                                  color: Color(0xFF1B5E20),
                                                  size: 20.0,
                                                ),
                                              ),
                                              style: GoogleFonts.inter(
                                                fontSize: 16.0,
                                                color: Color(0xFF424242),
                                              ),
                                              cursorColor: Color(0xFF1B5E20),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    
                                    // Email Field
                                    Container(
                                      width: double.infinity,
                                      margin: EdgeInsets.only(bottom: 24.0),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Email *',
                                            style: GoogleFonts.inter(
                                              fontSize: 14.0,
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFF1B5E20),
                                            ),
                                          ),
                                          SizedBox(height: 8.0),
                                          Container(
                                    decoration: BoxDecoration(
                                              color: Color(0xFFF8F9FA),
                                              borderRadius: BorderRadius.circular(16.0),
                                      border: Border.all(
                                                color: Color(0xFFE8F5E8),
                                                width: 2.0,
                                              ),
                                            ),
                                              child: TextFormField(
                                              controller: _model.emailTextController,
                                              focusNode: _model.emailFocusNode,
                                                autofocus: false,
                                                obscureText: false,
                                                decoration: InputDecoration(
                                                  isDense: true,
                                                hintText: 'Enter beneficiary email',
                                                hintStyle: GoogleFonts.inter(
                                                  color: Color(0xFF9E9E9E),
                                                  fontSize: 14.0,
                                                ),
                                                enabledBorder: OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                    color: Colors.transparent,
                                                    width: 0.0,
                                                    ),
                                                  borderRadius: BorderRadius.circular(16.0),
                                                  ),
                                                focusedBorder: OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                    color: Color(0xFF1B5E20),
                                                    width: 2.0,
                                                    ),
                                                  borderRadius: BorderRadius.circular(16.0),
                                                  ),
                                                errorBorder: OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                    color: Color(0xFFE53643),
                                                    width: 2.0,
                                                  ),
                                                  borderRadius: BorderRadius.circular(16.0),
                                                ),
                                                focusedErrorBorder: OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                    color: Color(0xFFE53643),
                                                    width: 2.0,
                                                  ),
                                                  borderRadius: BorderRadius.circular(16.0),
                                                  ),
                                                  filled: true,
                                                fillColor: Color(0xFFF8F9FA),
                                                contentPadding: EdgeInsetsDirectional.fromSTEB(20.0, 16.0, 20.0, 16.0),
                                                prefixIcon: Icon(
                                                  Icons.email_outlined,
                                                  color: Color(0xFF1B5E20),
                                                  size: 20.0,
                                                ),
                                              ),
                                              style: GoogleFonts.inter(
                                                fontSize: 16.0,
                                                color: Color(0xFF424242),
                                              ),
                                              cursorColor: Color(0xFF1B5E20),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                
                                // Action Buttons
                                Row(
                                        children: [
                                    // Cancel Button
                                          Expanded(
                                            child: Container(
                                        height: 48.0,
                                        child: ElevatedButton(
                                          onPressed: () async {
                                            Navigator.pop(context);
                                          },
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Color(0xFFF5F5F5),
                                            foregroundColor: Color(0xFF757575),
                                            elevation: 0.0,
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(12.0),
                                            ),
                                          ),
                                          child: Text(
                                            'Cancel',
                                            style: GoogleFonts.inter(
                                              fontSize: 14.0,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 16.0),
                                    // Add Beneficiary Button
                                    Expanded(
                                      child: Container(
                                        height: 48.0,
                                        child: ElevatedButton(
                                          onPressed: () async {
                                            // Search for a user with matching email and full name
                                            UsersRecord? foundUser;
                                            for (var user in profileCardUsersRecordList) {
                                              if (user.email == _model.emailTextController.text &&
                                                  user.fullname == _model.fnameTextController.text) {
                                                foundUser = user;
                                                break;
                                              }
                                            }
                                            
                                            if (foundUser != null) {
                                              var confirmDialogResponse =
                                                  await showDialog<bool>(
                                                        context: context,
                                                        builder:
                                                            (alertDialogContext) {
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
                                                                    'Add Beneficiary',
                                                                    style: GoogleFonts.interTight(
                                                                      fontSize: 18.0,
                                                                      fontWeight: FontWeight.w600,
                                                                      color: Color(0xFF1B5E20),
                                            ),
                                          ),
                                        ],
                                      ),
                                                              content: Text(
                                                                  'Are you sure you want to add ${foundUser?.fullname ?? 'this person'} as a beneficiary? They will be able to pay for the contract.',
                                                                style: GoogleFonts.inter(
                                                                  fontSize: 14.0,
                                                                  color: Color(0xFF424242),
                                                                ),
                                                              ),
                                                            actions: [
                                                              TextButton(
                                                                onPressed: () =>
                                                                    Navigator.pop(
                                                                          alertDialogContext, false),
                                                                child: Text(
                                                                      'Cancel',
                                                                    style: GoogleFonts.inter(
                                                                      color: Color(0xFF757575),
                                                                      fontWeight: FontWeight.w500,
                                                              ),
                                                                  ),
                                                                ),
                                                                ElevatedButton(
                                                                onPressed: () =>
                                                                    Navigator.pop(
                                                                          alertDialogContext, true),
                                                                  style: ElevatedButton.styleFrom(
                                                                    backgroundColor: Color(0xFF1B5E20),
                                                                    foregroundColor: Colors.white,
                                                                    elevation: 0.0,
                                                                    shape: RoundedRectangleBorder(
                                                                      borderRadius: BorderRadius.circular(12.0),
                                                                    ),
                                                                  ),
                                                                child: Text(
                                                                      'Confirm',
                                                                    style: GoogleFonts.inter(
                                                                      fontWeight: FontWeight.w600,
                                                                    ),
                                                                  ),
                                                              ),
                                                            ],
                                                          ),
                                                        );
                                                      },
                                                    ) ??
                                                    false;
                                            if (confirmDialogResponse) {
                                                try {
                                                  // Get the current contract data to ensure we have all necessary information
                                                  final contractData = await widget.ref!.get();
                                                  final contractDoc = contractData.data() as Map<String, dynamic>?;
                                                  
                                                  if (contractDoc != null) {
                                                    // Update the existing document to add the beneficiary
                                                    await widget.ref!.update({
                                                ...mapToFirestore(
                                                  {
                                                          'add': 'beneficiary',
                                                          'regisFullName': FieldValue.arrayUnion([
                                                            _model.fnameTextController.text
                                                          ]),
                                                          'regisEmail': FieldValue.arrayUnion([
                                                            _model.emailTextController.text
                                                    ]),
                                                  },
                                                ),
                                              });
                                                    
                                                    // Show success dialog
                                                    await showDialog(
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
                                                                    Icons.check_circle_rounded,
                                                                    color: Color(0xFF4CAF50),
                                                                    size: 20.0,
                                                                  ),
                                                                ),
                                                                SizedBox(width: 12.0),
                                                                Text(
                                                                  'Success',
                                                                  style: GoogleFonts.interTight(
                                                                    fontSize: 18.0,
                                                                    fontWeight: FontWeight.w600,
                                                                    color: Color(0xFF1B5E20),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                            content: Text(
                                                                'Beneficiary has been added successfully! They can now pay for the contract.',
                                                              style: GoogleFonts.inter(
                                                                fontSize: 14.0,
                                                                color: Color(0xFF424242),
                                                              ),
                                                            ),
                                                            actions: [
                                                              ElevatedButton(
                                                                onPressed: () {
                                                                  Navigator.pop(alertDialogContext);
                                                                  Navigator.pop(context);
                                                                },
                                                                style: ElevatedButton.styleFrom(
                                                                  backgroundColor: Color(0xFF1B5E20),
                                                                  foregroundColor: Colors.white,
                                                                  elevation: 0.0,
                                                                  shape: RoundedRectangleBorder(
                                                                    borderRadius: BorderRadius.circular(12.0),
                                                                  ),
                                                                ),
                                                                child: Text(
                                                                    'OK',
                                                                  style: GoogleFonts.inter(
                                                                    fontWeight: FontWeight.w600,
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        );
                                                      },
                                                    );
                                            } else {
                                                    throw Exception('Contract data not found');
                                                  }
                                                } catch (e) {
                                                  // Show error dialog
                                              await showDialog(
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
                                                                  Icons.error_rounded,
                                                                  size: 20.0,
                                                                  color: Color(0xFFE53643),
                                                                ),
                                                              ),
                                                              SizedBox(width: 12.0),
                                                              Text(
                                                                'Error',
                                                                style: GoogleFonts.interTight(
                                                                  fontSize: 18.0,
                                                                  fontWeight: FontWeight.w600,
                                                                  color: Color(0xFF1B5E20),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                      content: Text(
                                                              'Failed to add beneficiary. Please try again.',
                                                            style: GoogleFonts.inter(
                                                              fontSize: 14.0,
                                                              color: Color(0xFF424242),
                                                            ),
                                                          ),
                                                      actions: [
                                                            ElevatedButton(
                                                          onPressed: () =>
                                                                  Navigator.pop(alertDialogContext),
                                                              style: ElevatedButton.styleFrom(
                                                                backgroundColor: Color(0xFF1B5E20),
                                                                foregroundColor: Colors.white,
                                                                elevation: 0.0,
                                                                shape: RoundedRectangleBorder(
                                                                  borderRadius: BorderRadius.circular(12.0),
                                                                ),
                                                              ),
                                                              child: Text(
                                                                  'OK',
                                                                style: GoogleFonts.inter(
                                                                  fontWeight: FontWeight.w600,
                                                                ),
                                                              ),
                                                        ),
                                                      ],
                                                    ),
                                                  );
                                                },
                                              );
                                                }
                                            }
                                          } else {
                                            await showDialog(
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
                                                              Icons.error_rounded,
                                                              size: 20.0,
                                                              color: Color(0xFFE53643),
                                                            ),
                                                          ),
                                                          SizedBox(width: 12.0),
                                                          Text(
                                                            'Validation Error',
                                                            style: GoogleFonts.interTight(
                                                              fontSize: 18.0,
                                                              fontWeight: FontWeight.w600,
                                                              color: Color(0xFF1B5E20),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    content: Text(
                                                          'The email and full name must match an existing user account. Please verify the information and try again.',
                                                        style: GoogleFonts.inter(
                                                          fontSize: 14.0,
                                                          color: Color(0xFF424242),
                                                        ),
                                                      ),
                                                    actions: [
                                                        ElevatedButton(
                                                        onPressed: () =>
                                                              Navigator.pop(alertDialogContext),
                                                          style: ElevatedButton.styleFrom(
                                                            backgroundColor: Color(0xFF1B5E20),
                                                            foregroundColor: Colors.white,
                                                            elevation: 0.0,
                                                            shape: RoundedRectangleBorder(
                                                              borderRadius: BorderRadius.circular(12.0),
                                                            ),
                                                          ),
                                                          child: Text(
                                                              'OK',
                                                            style: GoogleFonts.inter(
                                                              fontWeight: FontWeight.w600,
                                                            ),
                                                          ),
                                                      ),
                                                    ],
                                                  ),
                                                );
                                              },
                                            );
                                          }
                                        },
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Color(0xFF1B5E20),
                                            foregroundColor: Colors.white,
                                            elevation: 0.0,
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(12.0),
                                            ),
                                          ),
                                          child: Text(
                                            'Add Beneficiary',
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
                          ],
                        ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
