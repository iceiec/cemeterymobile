import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'profile_model.dart';
import '../services/audit_trail_service.dart';
export 'profile_model.dart';

class ProfileWidget extends StatefulWidget {
  const ProfileWidget({super.key});

  static String routeName = 'profile';
  static String routePath = '/profile';

  @override
  State<ProfileWidget> createState() => _ProfileWidgetState();
}

class _ProfileWidgetState extends State<ProfileWidget> {
  late ProfileModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProfileModel());

    _model.fullnameTextController ??= TextEditingController(
        text: valueOrDefault(currentUserDocument?.fullname, ''));
    _model.fullnameFocusNode ??= FocusNode();
    _model.fullnameFocusNode!.addListener(() => safeSetState(() {}));
    _model.usernameTextController ??=
        TextEditingController(text: currentUserDisplayName);
    _model.usernameFocusNode ??= FocusNode();
    _model.usernameFocusNode!.addListener(() => safeSetState(() {}));
    _model.emailTextController ??=
        TextEditingController(text: currentUserEmail);
    _model.emailFocusNode ??= FocusNode();
    _model.emailFocusNode!.addListener(() => safeSetState(() {}));
    _model.phoneNumberTextController ??=
        TextEditingController(text: currentPhoneNumber);
    _model.phoneNumberFocusNode ??= FocusNode();
    _model.phoneNumberFocusNode!.addListener(() => safeSetState(() {}));
    
    // Log profile page access
    AuditTrailService().logProfileAction('PAGE_ACCESS', details: 'User accessed profile page');
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  // Validation methods
  bool _isFieldValid(String value, String fieldType) {
    if (value.trim().isEmpty) return false;
    
    if (fieldType == 'phone') {
      final trimmedValue = value.trim();
      return trimmedValue.startsWith('09') && trimmedValue.length == 11;
    }
    
    if (fieldType == 'email') {
      final trimmedValue = value.trim();
      // Basic email validation pattern
      final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
      return emailRegex.hasMatch(trimmedValue);
    }
    
    return true;
  }

  Color _getFieldBorderColor(String value, String fieldType, FocusNode? focusNode) {
    final hasFocus = focusNode?.hasFocus ?? false;
    
    if (_isFieldValid(value, fieldType)) {
      return hasFocus ? Color(0xFF1B5E20) : Color(0xFFE8F5E8);
    } else {
      return Color(0xFFE65100); // Red color for invalid fields
    }
  }

  List<BoxShadow>? _getFieldShadow(String value, String fieldType, FocusNode? focusNode) {
    final hasFocus = focusNode?.hasFocus ?? false;
    
    if (_isFieldValid(value, fieldType)) {
      return hasFocus ? [
        BoxShadow(
          color: Color(0xFF1B5E20).withOpacity(0.1),
          blurRadius: 8.0,
          offset: Offset(0.0, 2.0),
        ),
      ] : null;
    } else {
      return [
        BoxShadow(
          color: Color(0xFFE65100).withOpacity(0.2),
          blurRadius: 8.0,
          offset: Offset(0.0, 2.0),
        ),
      ];
    }
  }

  String? _getFieldErrorMessage(String value, String fieldType) {
    if (value.trim().isEmpty) {
      if (fieldType == 'text' && value == _model.usernameTextController?.text) {
        return "You must put a display name";
      }
      return null;
    }
    
    if (fieldType == 'phone') {
      final trimmedValue = value.trim();
      if (!trimmedValue.startsWith('09') || trimmedValue.length != 11) {
        return "The number should be 11 numbers and should start with 09.";
      }
    }
    
    return null;
  }

  @override
  Widget build(BuildContext context) {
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
                'Edit Profile',
                style: GoogleFonts.interTight(
                  fontSize: 24.0,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1B5E20),
                ),
              ),
              centerTitle: false,
              toolbarHeight: 80.0,
            )
          : null,
      body: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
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

            // Profile Form Section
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
                    SizedBox(height: 24.0),
                    
                    // Full Name Field
                    _buildFormField(
                      controller: _model.fullnameTextController,
                      focusNode: _model.fullnameFocusNode,
                      label: 'Full Name',
                      icon: Icons.person_rounded,
                      fieldType: 'text',
                      readOnly: true,
                      validator: _model.fullnameTextControllerValidator.asValidator(context),
                    ),
                    
                    SizedBox(height: 20.0),
                    
                    // Username Field
                    _buildFormField(
                      controller: _model.usernameTextController,
                      focusNode: _model.usernameFocusNode,
                      label: 'Display Name',
                      icon: Icons.badge_rounded,
                      fieldType: 'text',
                      validator: _model.usernameTextControllerValidator.asValidator(context),
                    ),
                    
                    SizedBox(height: 20.0),
                    
                    // Email Field
                    _buildFormField(
                      controller: _model.emailTextController,
                      focusNode: _model.emailFocusNode,
                      label: 'Email Address',
                      icon: Icons.email_rounded,
                      fieldType: 'email',
                      readOnly: true,
                      validator: _model.emailTextControllerValidator.asValidator(context),
                    ),
                    
                    SizedBox(height: 20.0),
                    
                    // Phone Number Field
                    _buildFormField(
                      controller: _model.phoneNumberTextController,
                      focusNode: _model.phoneNumberFocusNode,
                      label: 'Phone Number',
                      icon: Icons.phone_rounded,
                      fieldType: 'phone',
                      validator: _model.phoneNumberTextControllerValidator.asValidator(context),
                    ),
                    
                    SizedBox(height: 32.0),
                    
                    // Save Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () async {
                          // Validate form data before saving
                          final displayName = _model.usernameTextController.text.trim();
                          final phoneNumber = _model.phoneNumberTextController.text.trim();
                          
                          // Check for null/empty values and phone number format
                          List<String> emptyFields = [];
                          List<String> invalidFields = [];
                          
                          if (displayName.isEmpty) {
                            emptyFields.add('Display Name');
                          }
                          
                          if (phoneNumber.isEmpty) {
                            emptyFields.add('Phone Number');
                          } else if (!phoneNumber.startsWith('09') || phoneNumber.length != 11) {
                            invalidFields.add('Phone Number (must start with 09 and be 11 digits)');
                          }
                          
                          // Show warning if any fields are empty or invalid
                          if (emptyFields.isNotEmpty || invalidFields.isNotEmpty) {
                            // Log validation failure
                            await AuditTrailService().logProfileAction('VALIDATION_FAILED', 
                              details: 'User attempted to save profile with invalid fields: ${[...emptyFields, ...invalidFields].join(', ')}'
                            );
                            
                            List<Widget> errorMessages = [];
                            
                            if (emptyFields.isNotEmpty) {
                              errorMessages.add(
                                Text(
                                  'Please fill in all required fields:',
                                  style: GoogleFonts.inter(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14.0,
                                  ),
                                ),
                              );
                              errorMessages.add(
                                Text(
                                  emptyFields.join(', '),
                                  style: GoogleFonts.inter(
                                    color: Colors.white,
                                    fontSize: 13.0,
                                  ),
                                ),
                              );
                            }
                            
                            if (invalidFields.isNotEmpty) {
                              if (emptyFields.isNotEmpty) {
                                errorMessages.add(SizedBox(height: 8.0));
                              }
                              errorMessages.add(
                                Text(
                                  'Invalid format:',
                                  style: GoogleFonts.inter(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14.0,
                                  ),
                                ),
                              );
                              errorMessages.add(
                                Text(
                                  invalidFields.join(', '),
                                  style: GoogleFonts.inter(
                                    color: Colors.white,
                                    fontSize: 13.0,
                                  ),
                                ),
                              );
                            }
                            
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: errorMessages,
                                ),
                                backgroundColor: Color(0xFFE65100),
                                behavior: SnackBarBehavior.floating,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                duration: Duration(seconds: 5),
                                action: SnackBarAction(
                                  label: 'OK',
                                  textColor: Colors.white,
                                  onPressed: () {
                                    ScaffoldMessenger.of(context).hideCurrentSnackBar();
                                  },
                                ),
                              ),
                            );
                            return; // Exit early if validation fails
                          }
                          
                          // Log profile update attempt
                          await AuditTrailService().logProfileAction('UPDATE_ATTEMPT', 
                            details: 'User attempted to update profile information'
                          );
                          
                          await currentUserReference!
                              .update(createUsersRecordData(
                            displayName: displayName,
                            phoneNumber: phoneNumber,
                          ));
                          
                          // Log successful profile update
                          await AuditTrailService().logProfileAction('UPDATE_SUCCESS', 
                            details: 'User successfully updated profile information'
                          );
                          
                          // Show success message
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Profile updated successfully!',
                                style: GoogleFonts.inter(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              backgroundColor: Color(0xFF4CAF50),
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12.0),
                              ),
                            ),
                          );
                          
                          // Navigate back
                          context.safePop();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF1B5E20),
                          foregroundColor: Colors.white,
                          elevation: 0.0,
                          shadowColor: Colors.transparent,
                          padding: EdgeInsets.symmetric(vertical: 16.0),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16.0),
                          ),
                        ),
                        child: Text(
                          'Save Changes',
                          style: GoogleFonts.interTight(
                            fontSize: 16.0,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                            letterSpacing: 0.0,
                          ),
                        ),
                      ),
                    ),
                    
                  ],
                ),
              ),
            ),
            
            SizedBox(height: 32.0),
          ],
        ),
      ),
    );
  }

  Widget _buildFormField({
    required TextEditingController? controller,
    required FocusNode? focusNode,
    required String label,
    required IconData icon,
    required String fieldType,
    bool readOnly = false,
    String? Function(String?)? validator,
  }) {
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
            color: readOnly ? Color(0xFFF5F5F5) : Colors.white,
            borderRadius: BorderRadius.circular(16.0),
            border: Border.all(
              color: _getFieldBorderColor(controller?.text ?? '', fieldType, focusNode),
              width: 2.0,
            ),
            boxShadow: _getFieldShadow(controller?.text ?? '', fieldType, focusNode),
          ),
          child: TextFormField(
            controller: controller,
            focusNode: focusNode,
            readOnly: readOnly,
            obscureText: false,
            onChanged: (value) {
              // Trigger validation by calling setState
              setState(() {});
            },
            decoration: InputDecoration(
              hintText: 'Enter your $label',
              hintStyle: GoogleFonts.inter(
                fontSize: 14.0,
                color: Color(0xFFBDBDBD),
              ),
              prefixIcon: Container(
                margin: EdgeInsets.all(12.0),
                padding: EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  color: readOnly ? Color(0xFFE8F5E8) : Color(0xFFF8F9FA),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: Icon(
                  icon,
                  color: readOnly ? Color(0xFF757575) : Color(0xFF1B5E20),
                  size: 20.0,
                ),
              ),
              border: InputBorder.none,
              contentPadding: EdgeInsetsDirectional.fromSTEB(16.0, 20.0, 16.0, 20.0),
            ),
            style: GoogleFonts.inter(
              fontSize: 16.0,
              color: readOnly ? Color(0xFF757575) : Color(0xFF424242),
              fontWeight: FontWeight.w500,
            ),
            validator: validator,
            inputFormatters: [
              if (!isAndroid && !isiOS)
                TextInputFormatter.withFunction((oldValue, newValue) {
                  return TextEditingValue(
                    selection: newValue.selection,
                    text: newValue.text.toCapitalization(TextCapitalization.words),
                  );
                }),
            ],
          ),
        ),
        // Error message below field
        if (_getFieldErrorMessage(controller?.text ?? '', fieldType) != null) ...[
          SizedBox(height: 8.0),
          Padding(
            padding: EdgeInsets.only(left: 4.0),
            child: Text(
              _getFieldErrorMessage(controller?.text ?? '', fieldType)!,
              style: GoogleFonts.inter(
                fontSize: 12.0,
                color: Color(0xFFE65100),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
