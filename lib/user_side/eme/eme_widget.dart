import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import '/utils/responsive_utils.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'eme_model.dart';
export 'eme_model.dart';

class EmeWidget extends StatefulWidget {
  const EmeWidget({super.key});

  static String routeName = 'Eme';
  static String routePath = '/eme';

  @override
  State<EmeWidget> createState() => _EmeWidgetState();
}

class _EmeWidgetState extends State<EmeWidget> {
  late EmeModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EmeModel());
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
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFFF8F9FA),
                Colors.white,
              ],
            ),
          ),
          child: Stack(
            children: [
              // Background Elements - Responsive
              Positioned(
                top: ResponsiveUtils.isMobile(context) ? -80.0 : -120.0,
                left: ResponsiveUtils.isMobile(context) ? -80.0 : -120.0,
                child: Container(
                  width: ResponsiveUtils.getResponsiveWidth(context, 
                    mobile: 200.0, tablet: 250.0, desktop: 300.0, largeDesktop: 350.0),
                  height: ResponsiveUtils.getResponsiveHeight(context, 
                    mobile: 200.0, tablet: 250.0, desktop: 300.0, largeDesktop: 350.0),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFFE8F5E8).withOpacity(0.4),
                  ),
                ),
              ),
              Positioned(
                bottom: ResponsiveUtils.isMobile(context) ? -120.0 : -180.0,
                right: ResponsiveUtils.isMobile(context) ? -120.0 : -180.0,
                child: Container(
                  width: ResponsiveUtils.getResponsiveWidth(context, 
                    mobile: 250.0, tablet: 300.0, desktop: 400.0, largeDesktop: 450.0),
                  height: ResponsiveUtils.getResponsiveHeight(context, 
                    mobile: 250.0, tablet: 300.0, desktop: 400.0, largeDesktop: 450.0),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFFE8F5E8).withOpacity(0.3),
                  ),
                ),
              ),
              
              // Main Content
              ResponsiveContainer(
                maxWidth: ResponsiveUtils.getResponsiveMaxWidth(context),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    // Header Section
                    Container(
                      width: double.infinity,
                      padding: ResponsiveUtils.getResponsivePaddingDirectional(context,
                        mobile: EdgeInsetsDirectional.fromSTEB(16.0, 60.0, 16.0, 30.0),
                        tablet: EdgeInsetsDirectional.fromSTEB(24.0, 80.0, 24.0, 40.0),
                        desktop: EdgeInsetsDirectional.fromSTEB(32.0, 100.0, 32.0, 50.0),
                        largeDesktop: EdgeInsetsDirectional.fromSTEB(40.0, 120.0, 40.0, 60.0),
                      ),
                      child: Column(
                        children: [
                          // Logo
                          Container(
                            width: ResponsiveUtils.getResponsiveWidth(context,
                              mobile: 100.0, tablet: 120.0, desktop: 140.0, largeDesktop: 160.0),
                            height: ResponsiveUtils.getResponsiveHeight(context,
                              mobile: 100.0, tablet: 120.0, desktop: 140.0, largeDesktop: 160.0),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0x20000000),
                                  blurRadius: ResponsiveUtils.getResponsiveSpacing(context,
                                    mobile: 16.0, tablet: 20.0, desktop: 24.0, largeDesktop: 28.0),
                                  offset: Offset(0.0, ResponsiveUtils.getResponsiveSpacing(context,
                                    mobile: 8.0, tablet: 10.0, desktop: 12.0, largeDesktop: 14.0)),
                                ),
                              ],
                            ),
                            child: ClipOval(
                              child: Image.asset(
                                'assets/images/logo.png',
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    decoration: BoxDecoration(
                                      color: Color(0xFFE8F5E8),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.location_on_rounded,
                                      size: ResponsiveUtils.getResponsiveFontSize(context,
                                        mobile: 40.0, tablet: 50.0, desktop: 60.0, largeDesktop: 70.0),
                                      color: Color(0xFF1B5E20),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                          SizedBox(height: ResponsiveUtils.getResponsiveSpacing(context,
                            mobile: 24.0, tablet: 28.0, desktop: 32.0, largeDesktop: 36.0)),
                          
                          // Title
                          Text(
                            'Baliwag City Cemetery',
                            style: GoogleFonts.interTight(
                              fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                mobile: 28.0, tablet: 32.0, desktop: 36.0, largeDesktop: 40.0),
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF1B5E20),
                              letterSpacing: -0.5,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: ResponsiveUtils.getResponsiveSpacing(context,
                            mobile: 8.0, tablet: 10.0, desktop: 12.0, largeDesktop: 14.0)),
                          
                          // Subtitle
                          Text(
                            'Honoring memories with serene resting places',
                            style: GoogleFonts.inter(
                              fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                mobile: 14.0, tablet: 16.0, desktop: 18.0, largeDesktop: 20.0),
                              color: Color(0xFF424242),
                              fontWeight: FontWeight.w400,
                              height: 1.4,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  
                    // Action Buttons Section
                    Expanded(
                      child: Padding(
                        padding: ResponsiveUtils.getResponsivePaddingDirectional(context,
                          mobile: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 30.0),
                          tablet: EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 40.0),
                          desktop: EdgeInsetsDirectional.fromSTEB(32.0, 0.0, 32.0, 50.0),
                          largeDesktop: EdgeInsetsDirectional.fromSTEB(40.0, 0.0, 40.0, 60.0),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Sign In Button
                            Container(
                              width: double.infinity,
                              height: ResponsiveUtils.getResponsiveHeight(context,
                                mobile: 50.0, tablet: 55.0, desktop: 60.0, largeDesktop: 65.0),
                              child: ElevatedButton(
                                onPressed: () async {
                                  context.pushNamed(LoginSignupPageWidget.routeName);
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Color(0xFF1B5E20),
                                  foregroundColor: Colors.white,
                                  elevation: 0.0,
                                  shadowColor: Colors.transparent,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(ResponsiveUtils.getResponsiveBorderRadius(context,
                                      mobile: 12.0, tablet: 14.0, desktop: 16.0, largeDesktop: 18.0)),
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.login_rounded,
                                      size: ResponsiveUtils.getResponsiveFontSize(context,
                                        mobile: 20.0, tablet: 22.0, desktop: 24.0, largeDesktop: 26.0),
                                    ),
                                    SizedBox(width: ResponsiveUtils.getResponsiveSpacing(context,
                                      mobile: 8.0, tablet: 10.0, desktop: 12.0, largeDesktop: 14.0)),
                                    Text(
                                      'Sign In',
                                      style: GoogleFonts.inter(
                                        fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                          mobile: 16.0, tablet: 17.0, desktop: 18.0, largeDesktop: 20.0),
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(height: ResponsiveUtils.getResponsiveSpacing(context,
                              mobile: 16.0, tablet: 18.0, desktop: 20.0, largeDesktop: 22.0)),
                            
                            // Create Account Button
                            Container(
                              width: double.infinity,
                              height: ResponsiveUtils.getResponsiveHeight(context,
                                mobile: 50.0, tablet: 55.0, desktop: 60.0, largeDesktop: 65.0),
                              child: ElevatedButton(
                                onPressed: () async {
                                  context.pushNamed(SignupWidget.routeName);
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: Color(0xFF1B5E20),
                                  elevation: 0.0,
                                  shadowColor: Colors.transparent,
                                  side: BorderSide(
                                    color: Color(0xFF1B5E20),
                                    width: 2.0,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(ResponsiveUtils.getResponsiveBorderRadius(context,
                                      mobile: 12.0, tablet: 14.0, desktop: 16.0, largeDesktop: 18.0)),
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.person_add_rounded,
                                      size: ResponsiveUtils.getResponsiveFontSize(context,
                                        mobile: 20.0, tablet: 22.0, desktop: 24.0, largeDesktop: 26.0),
                                    ),
                                    SizedBox(width: ResponsiveUtils.getResponsiveSpacing(context,
                                      mobile: 8.0, tablet: 10.0, desktop: 12.0, largeDesktop: 14.0)),
                                    Text(
                                      'Create Account',
                                      style: GoogleFonts.inter(
                                        fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                          mobile: 16.0, tablet: 17.0, desktop: 18.0, largeDesktop: 20.0),
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(height: ResponsiveUtils.getResponsiveSpacing(context,
                              mobile: 32.0, tablet: 36.0, desktop: 40.0, largeDesktop: 44.0)),
                            
                            // Generate QR Code Button
                            Container(
                              width: double.infinity,
                              height: ResponsiveUtils.getResponsiveHeight(context,
                                mobile: 50.0, tablet: 55.0, desktop: 60.0, largeDesktop: 65.0),
                              child: ElevatedButton(
                                onPressed: () async {
                                  print('QR button pressed');
                                  if (!mounted) return;
                                  _showVisitorInfoDialog(context);
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Color(0xFF4CAF50),
                                  foregroundColor: Colors.white,
                                  elevation: 0.0,
                                  shadowColor: Colors.transparent,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(ResponsiveUtils.getResponsiveBorderRadius(context,
                                      mobile: 12.0, tablet: 14.0, desktop: 16.0, largeDesktop: 18.0)),
                                  ),
                                ),
                                child: _model.isGeneratingQR
                                    ? SizedBox(
                                        width: ResponsiveUtils.getResponsiveFontSize(context,
                                          mobile: 20.0, tablet: 22.0, desktop: 24.0, largeDesktop: 26.0),
                                        height: ResponsiveUtils.getResponsiveFontSize(context,
                                          mobile: 20.0, tablet: 22.0, desktop: 24.0, largeDesktop: 26.0),
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2.0,
                                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                        ),
                                      )
                                    : Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.qr_code_2_rounded,
                                            size: ResponsiveUtils.getResponsiveFontSize(context,
                                              mobile: 20.0, tablet: 22.0, desktop: 24.0, largeDesktop: 26.0),
                                          ),
                                          SizedBox(width: ResponsiveUtils.getResponsiveSpacing(context,
                                            mobile: 8.0, tablet: 10.0, desktop: 12.0, largeDesktop: 14.0)),
                                          Text(
                                            'Generate QR Code',
                                            style: GoogleFonts.inter(
                                              fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                                mobile: 16.0, tablet: 17.0, desktop: 18.0, largeDesktop: 20.0),
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                              ),
                            ),
                            SizedBox(height: ResponsiveUtils.getResponsiveSpacing(context,
                              mobile: 32.0, tablet: 36.0, desktop: 40.0, largeDesktop: 44.0)),
                            
                            // Explore Section Title
                            Text(
                              'Explore without an account',
                              style: GoogleFonts.inter(
                                fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                  mobile: 18.0, tablet: 20.0, desktop: 22.0, largeDesktop: 24.0),
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF1B5E20),
                                letterSpacing: -0.3,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: ResponsiveUtils.getResponsiveSpacing(context,
                              mobile: 20.0, tablet: 22.0, desktop: 24.0, largeDesktop: 26.0)),
                            
                            // Side by side buttons
                            Row(
                              children: [
                                // 360 Navigation Button
                                Expanded(
                                  child: Container(
                                    height: ResponsiveUtils.getResponsiveHeight(context,
                                      mobile: 50.0, tablet: 55.0, desktop: 60.0, largeDesktop: 65.0),
                                    margin: EdgeInsets.only(
                                      right: ResponsiveUtils.getResponsiveSpacing(context,
                                        mobile: 8.0, tablet: 10.0, desktop: 12.0, largeDesktop: 14.0),
                                    ),
                                    child: ElevatedButton(
                                      onPressed: () async {
                                        context.pushNamed('formnavigation');
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Color(0xFF2196F3),
                                        foregroundColor: Colors.white,
                                        elevation: 0.0,
                                        shadowColor: Colors.transparent,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(ResponsiveUtils.getResponsiveBorderRadius(context,
                                            mobile: 12.0, tablet: 14.0, desktop: 16.0, largeDesktop: 18.0)),
                                        ),
                                      ),
                                      child: Center(
                                        child: Text(
                                          '360 NAVIGATION',
                                          style: GoogleFonts.inter(
                                            fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                              mobile: 14.0, tablet: 15.0, desktop: 16.0, largeDesktop: 17.0),
                                            fontWeight: FontWeight.w600,
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                
                                // Kiosk Button
                                Expanded(
                                  child: Container(
                                    height: ResponsiveUtils.getResponsiveHeight(context,
                                      mobile: 50.0, tablet: 55.0, desktop: 60.0, largeDesktop: 65.0),
                                    margin: EdgeInsets.only(
                                      left: ResponsiveUtils.getResponsiveSpacing(context,
                                        mobile: 8.0, tablet: 10.0, desktop: 12.0, largeDesktop: 14.0),
                                    ),
                                    child: ElevatedButton(
                                      onPressed: () async {
                                        context.pushNamed('cemetery-kiosk-navigation');
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Color(0xFF1976D2),
                                        foregroundColor: Colors.white,
                                        elevation: 0.0,
                                        shadowColor: Colors.transparent,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(ResponsiveUtils.getResponsiveBorderRadius(context,
                                            mobile: 12.0, tablet: 14.0, desktop: 16.0, largeDesktop: 18.0)),
                                        ),
                                      ),
                                      child: Center(
                                        child: Text(
                                          'KIOSK',
                                          style: GoogleFonts.inter(
                                            fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                              mobile: 14.0, tablet: 15.0, desktop: 16.0, largeDesktop: 17.0),
                                            fontWeight: FontWeight.w600,
                                          ),
                                          textAlign: TextAlign.center,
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
                    ),
                  
                    // Terms Section
                    Padding(
                      padding: ResponsiveUtils.getResponsivePaddingDirectional(context,
                        mobile: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 20.0),
                        tablet: EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 24.0),
                        desktop: EdgeInsetsDirectional.fromSTEB(32.0, 0.0, 32.0, 28.0),
                        largeDesktop: EdgeInsetsDirectional.fromSTEB(40.0, 0.0, 40.0, 32.0),
                      ),
                      child: Container(
                        padding: ResponsiveUtils.getResponsivePadding(context,
                          mobile: 16.0,
                          tablet: 18.0,
                          desktop: 20.0,
                          largeDesktop: 22.0,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.8),
                          borderRadius: BorderRadius.circular(ResponsiveUtils.getResponsiveBorderRadius(context,
                            mobile: 12.0, tablet: 14.0, desktop: 16.0, largeDesktop: 18.0)),
                          border: Border.all(
                            color: Color(0xFFE8F5E8),
                            width: 1.0,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.info_outline_rounded,
                              size: ResponsiveUtils.getResponsiveFontSize(context,
                                mobile: 16.0, tablet: 18.0, desktop: 20.0, largeDesktop: 22.0),
                              color: Color(0xFF1B5E20),
                            ),
                            SizedBox(width: ResponsiveUtils.getResponsiveSpacing(context,
                              mobile: 6.0, tablet: 7.0, desktop: 8.0, largeDesktop: 9.0)),
                            Flexible(
                              child: RichText(
                                textAlign: TextAlign.center,
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: 'By continuing, you agree to our ',
                                      style: GoogleFonts.inter(
                                        fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                          mobile: 12.0, tablet: 13.0, desktop: 14.0, largeDesktop: 15.0),
                                        color: Color(0xFF757575),
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    TextSpan(
                                      text: 'Terms of Service',
                                      style: GoogleFonts.inter(
                                        fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                          mobile: 12.0, tablet: 13.0, desktop: 14.0, largeDesktop: 15.0),
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF1B5E20),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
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

  // Show Visitor Information Input Dialog
  void _showVisitorInfoDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Enter Your Information',
            style: GoogleFonts.inter(
              fontWeight: FontWeight.w600,
              color: Color(0xFF1B5E20),
            ),
          ),
          content: SingleChildScrollView(
            child: Form(
              key: _model.formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                Text(
                  'Please enter your information to generate a visitor QR code:',
                  style: GoogleFonts.inter(
                    fontSize: 14.0,
                    color: Color(0xFF424242),
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 20.0),
                
                // Full Name Field
                TextFormField(
                  controller: _model.nameController,
                  focusNode: _model.nameFocusNode,
                  autofocus: true,
                  decoration: InputDecoration(
                    labelText: 'Full Name',
                    hintText: 'Enter your full name',
                    hintStyle: GoogleFonts.inter(
                      color: Color(0xFF9E9E9E),
                    ),
                    labelStyle: GoogleFonts.inter(
                      color: Color(0xFF1B5E20),
                      fontWeight: FontWeight.w500,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xFFE0E0E0)),
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xFF1B5E20)),
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.red),
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.red),
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                  ),
                  style: GoogleFonts.inter(
                    fontSize: 16.0,
                    color: Color(0xFF424242),
                  ),
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Full name is required';
                    }
                    final words = value.trim().split(RegExp(r'\s+'));
                    if (words.length < 2) {
                      return 'Please enter at least 2 words for your full name';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 16.0),
                
                // Contact Number Field
                TextFormField(
                  controller: _model.contactController,
                  focusNode: _model.contactFocusNode,
                  decoration: InputDecoration(
                    labelText: 'Contact Number',
                    hintText: '09XXXXXXXXX (11 digits)',
                    hintStyle: GoogleFonts.inter(
                      color: Color(0xFF9E9E9E),
                    ),
                    labelStyle: GoogleFonts.inter(
                      color: Color(0xFF1B5E20),
                      fontWeight: FontWeight.w500,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xFFE0E0E0)),
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xFF1B5E20)),
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.red),
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.red),
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                  ),
                  style: GoogleFonts.inter(
                    fontSize: 16.0,
                    color: Color(0xFF424242),
                  ),
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.done,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Contact number is required';
                    }
                    if (!value.startsWith('09') || value.length != 11) {
                      return 'Contact number must start with 09 and be 11 digits';
                    }
                    return null;
                  },
                  onFieldSubmitted: (value) {
                    Navigator.of(context).pop();
                    _generateQRWithName();
                  },
                ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(
                'Cancel',
                style: GoogleFonts.inter(
                  color: Color(0xFF757575),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                if (_model.formKey?.currentState?.validate() ?? false) {
                  Navigator.of(context).pop();
                  _generateQRWithName();
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF1B5E20),
                foregroundColor: Colors.white,
              ),
              child: Text(
                'Generate QR',
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // Generate QR with entered name
  Future<void> _generateQRWithName() async {
    print('Generating QR with name: ${_model.nameController?.text}');
    if (!mounted) return;
    print('Calling generateQRCode...');
    final success = await _model.generateQRCode();
    if (!mounted) return;
    setState(() {}); // Refresh UI to show loading state
    print('QR generation result: $success');
    print('Generated data: ${_model.generatedQRData}');
    print('Last error: ${_model.lastError}');
    if (success && _model.generatedQRData != null && _model.generatedQRData!.isNotEmpty) {
      print('Showing QR dialog with data: ${_model.generatedQRData}');
      _showQRCodeDialog(context);
    } else {
      final message = _model.lastError ?? 'Failed to generate QR code. Please try again.';
      print('Showing error: $message');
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
    }
  }

  // Show QR Code Dialog
  void _showQRCodeDialog(BuildContext context) {
    if (_model.generatedQRData == null || _model.generatedQRData!.isEmpty) {
      print('Cannot show QR dialog - no data available');
      return;
    }
    
    showDialog(
      context: context,
      builder: (BuildContext context) {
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
              Container(
                padding: EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  color: Color(0xFFFFF9C4),
                  borderRadius: BorderRadius.circular(8.0),
                  border: Border.all(
                    color: Color(0xFFFF9800),
                    width: 1.0,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline_rounded,
                      color: Color(0xFFFF6F00),
                      size: 20.0,
                    ),
                    SizedBox(width: 8.0),
                    Expanded(
                      child: Text(
                        'Show this QR code to security to log your visit',
                        style: GoogleFonts.inter(
                          fontSize: 12.0,
                          color: Color(0xFF424242),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20.0),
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
                        size: 168.0, // 200 - 32 (padding)
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                      )
                    : Container(
                        width: 168.0,
                        height: 168.0,
                        color: Colors.grey[300],
                        child: Icon(
                          Icons.error_outline,
                          size: 50.0,
                          color: Colors.grey[600],
                        ),
                      ),
              ),
              SizedBox(height: 16.0),
              Container(
                padding: EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  color: Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Visitor Details:',
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.w600,
                        fontSize: 12.0,
                        color: Color(0xFF424242),
                      ),
                    ),
                    SizedBox(height: 4.0),
                    Text(
                      'ID: ${_model.visitorId}',
                      style: GoogleFonts.inter(
                        fontSize: 11.0,
                        color: Color(0xFF757575),
                      ),
                    ),
                    Text(
                      'Name: ${_model.visitorName}',
                      style: GoogleFonts.inter(
                        fontSize: 11.0,
                        color: Color(0xFF757575),
                      ),
                    ),
                    if (_model.visitorContactNumber != null && _model.visitorContactNumber!.isNotEmpty)
                      Text(
                        'Contact: ${_model.visitorContactNumber}',
                        style: GoogleFonts.inter(
                          fontSize: 11.0,
                          color: Color(0xFF757575),
                        ),
                      ),
                    if (_model.visitorAddress != null && _model.visitorAddress!.isNotEmpty)
                      Text(
                        'Address: ${_model.visitorAddress}',
                        style: GoogleFonts.inter(
                          fontSize: 11.0,
                          color: Color(0xFF757575),
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    Text(
                      'Generated: ${DateTime.now().toString().substring(0, 19)}',
                      style: GoogleFonts.inter(
                        fontSize: 11.0,
                        color: Color(0xFF757575),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF1B5E20),
                foregroundColor: Colors.white,
              ),
              child: Text(
                'Close',
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
