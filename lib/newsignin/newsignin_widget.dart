import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:ui';
import '/index.dart';
import '/utils/responsive_utils.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'newsignin_model.dart';
export 'newsignin_model.dart';

class NewsigninWidget extends StatefulWidget {
  const NewsigninWidget({super.key});

  static String routeName = 'newsignin';
  static String routePath = '/newsignin';

  @override
  State<NewsigninWidget> createState() => _NewsigninWidgetState();
}

class _NewsigninWidgetState extends State<NewsigninWidget> {
  late NewsigninModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NewsigninModel());

    _model.emailAddressTextController ??= TextEditingController();
    _model.emailAddressFocusNode ??= FocusNode();

    _model.passwordTextController ??= TextEditingController();
    _model.passwordFocusNode ??= FocusNode();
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
        backgroundColor: Color(0xFF1E3A8A), // Deep blue background
        body: SafeArea(
          top: true,
          child: ResponsiveContainer(
            maxWidth: ResponsiveUtils.getResponsiveMaxWidth(context),
            child: Column(
              children: [
                // Top Blue Header Section
                Expanded(
                  flex: ResponsiveUtils.isMobile(context) ? 2 : 2,
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0xFF1E3A8A),
                          Color(0xFF3B82F6),
                        ],
                      ),
                    ),
                    child: Stack(
                      children: [
                        // Background pattern with dots
                        Positioned.fill(
                          child: CustomPaint(
                            painter: DotsPatternPainter(),
                          ),
                        ),
                        // Content
                        Padding(
                          padding: ResponsiveUtils.getResponsivePaddingDirectional(context,
                            mobile: EdgeInsetsDirectional.fromSTEB(16.0, 50.0, 16.0, 20.0),
                            tablet: EdgeInsetsDirectional.fromSTEB(24.0, 60.0, 24.0, 24.0),
                            desktop: EdgeInsetsDirectional.fromSTEB(32.0, 70.0, 32.0, 28.0),
                            largeDesktop: EdgeInsetsDirectional.fromSTEB(40.0, 80.0, 40.0, 32.0),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // Logo
                              Container(
                                width: ResponsiveUtils.getResponsiveWidth(context,
                                  mobile: 60.0, tablet: 70.0, desktop: 80.0, largeDesktop: 90.0),
                                height: ResponsiveUtils.getResponsiveHeight(context,
                                  mobile: 60.0, tablet: 70.0, desktop: 80.0, largeDesktop: 90.0),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(ResponsiveUtils.getResponsiveBorderRadius(context,
                                    mobile: 15.0, tablet: 17.0, desktop: 20.0, largeDesktop: 22.0)),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.1),
                                      blurRadius: ResponsiveUtils.getResponsiveSpacing(context,
                                        mobile: 16.0, tablet: 18.0, desktop: 20.0, largeDesktop: 22.0),
                                      offset: Offset(0.0, ResponsiveUtils.getResponsiveSpacing(context,
                                        mobile: 8.0, tablet: 9.0, desktop: 10.0, largeDesktop: 11.0)),
                                    ),
                                  ],
                                ),
                                child: Icon(
                                  Icons.shield_outlined,
                                  color: Color(0xFF1E3A8A),
                                  size: ResponsiveUtils.getResponsiveFontSize(context,
                                    mobile: 30.0, tablet: 35.0, desktop: 40.0, largeDesktop: 45.0),
                                ),
                              ),
                              SizedBox(height: ResponsiveUtils.getResponsiveSpacing(context,
                                mobile: 20.0, tablet: 22.0, desktop: 24.0, largeDesktop: 26.0)),
                              // Title
                              Text(
                                'Sign in to your Account',
                                style: GoogleFonts.inter(
                                  fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                    mobile: 24.0, tablet: 26.0, desktop: 28.0, largeDesktop: 30.0),
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                  letterSpacing: -0.5,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              SizedBox(height: ResponsiveUtils.getResponsiveSpacing(context,
                                mobile: 8.0, tablet: 10.0, desktop: 12.0, largeDesktop: 14.0)),
                              // Subtitle
                              Text(
                                'Enter your email and password to log in',
                                style: GoogleFonts.inter(
                                  fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                    mobile: 14.0, tablet: 15.0, desktop: 16.0, largeDesktop: 17.0),
                                  fontWeight: FontWeight.w400,
                                  color: Colors.white.withOpacity(0.9),
                                  letterSpacing: 0.2,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              
                // White Card Section
                Expanded(
                  flex: 3,
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(ResponsiveUtils.getResponsiveBorderRadius(context,
                          mobile: 24.0, tablet: 28.0, desktop: 32.0, largeDesktop: 36.0)),
                        topRight: Radius.circular(ResponsiveUtils.getResponsiveBorderRadius(context,
                          mobile: 24.0, tablet: 28.0, desktop: 32.0, largeDesktop: 36.0)),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: ResponsiveUtils.getResponsiveSpacing(context,
                            mobile: 16.0, tablet: 18.0, desktop: 20.0, largeDesktop: 22.0),
                          offset: Offset(0.0, ResponsiveUtils.getResponsiveSpacing(context,
                            mobile: -4.0, tablet: -4.5, desktop: -5.0, largeDesktop: -6.0)),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: ResponsiveUtils.getResponsivePaddingDirectional(context,
                        mobile: EdgeInsetsDirectional.fromSTEB(16.0, 24.0, 16.0, 20.0),
                        tablet: EdgeInsetsDirectional.fromSTEB(24.0, 32.0, 24.0, 24.0),
                        desktop: EdgeInsetsDirectional.fromSTEB(32.0, 40.0, 32.0, 28.0),
                        largeDesktop: EdgeInsetsDirectional.fromSTEB(40.0, 48.0, 40.0, 32.0),
                      ),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // Continue with Google Button
                            Container(
                              height: ResponsiveUtils.getResponsiveHeight(context,
                                mobile: 50.0, tablet: 53.0, desktop: 56.0, largeDesktop: 59.0),
                              child: ElevatedButton(
                                onPressed: () async {
                                  // Google Sign In logic here
                                  final user = await authManager.signInWithGoogle(context);
                                  if (user != null) {
                                    context.pushNamedAuth(NewdashboardWidget.routeName, context.mounted);
                                  }
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: Colors.black,
                                  elevation: 0.0,
                                  side: BorderSide(
                                    color: Color(0xFFE5E7EB),
                                    width: 1.0,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(ResponsiveUtils.getResponsiveBorderRadius(context,
                                      mobile: 10.0, tablet: 11.0, desktop: 12.0, largeDesktop: 13.0)),
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    // Google Logo
                                    Container(
                                      width: ResponsiveUtils.getResponsiveFontSize(context,
                                        mobile: 18.0, tablet: 19.0, desktop: 20.0, largeDesktop: 21.0),
                                      height: ResponsiveUtils.getResponsiveFontSize(context,
                                        mobile: 18.0, tablet: 19.0, desktop: 20.0, largeDesktop: 21.0),
                                      decoration: BoxDecoration(
                                        image: DecorationImage(
                                          image: NetworkImage(
                                            'https://developers.google.com/identity/images/g-logo.png',
                                          ),
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: ResponsiveUtils.getResponsiveSpacing(context,
                                      mobile: 8.0, tablet: 10.0, desktop: 12.0, largeDesktop: 14.0)),
                                    Text(
                                      'Continue with Google',
                                      style: GoogleFonts.inter(
                                        fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                          mobile: 14.0, tablet: 15.0, desktop: 16.0, largeDesktop: 17.0),
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          
                            SizedBox(height: ResponsiveUtils.getResponsiveSpacing(context,
                              mobile: 20.0, tablet: 22.0, desktop: 24.0, largeDesktop: 26.0)),
                            
                            // Or login with separator
                            Row(
                              children: [
                                Expanded(
                                  child: Divider(
                                    color: Color(0xFFE5E7EB),
                                    thickness: 1.0,
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: ResponsiveUtils.getResponsiveSpacing(context,
                                      mobile: 12.0, tablet: 14.0, desktop: 16.0, largeDesktop: 18.0)),
                                  child: Text(
                                    'Or login with',
                                    style: GoogleFonts.inter(
                                      fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                        mobile: 12.0, tablet: 13.0, desktop: 14.0, largeDesktop: 15.0),
                                      color: Color(0xFF6B7280),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Divider(
                                    color: Color(0xFFE5E7EB),
                                    thickness: 1.0,
                                  ),
                                ),
                              ],
                            ),
                            
                            SizedBox(height: ResponsiveUtils.getResponsiveSpacing(context,
                              mobile: 20.0, tablet: 22.0, desktop: 24.0, largeDesktop: 26.0)),
                          
                            // Email Field
                            TextFormField(
                              controller: _model.emailAddressTextController,
                              focusNode: _model.emailAddressFocusNode,
                              autofillHints: [AutofillHints.email],
                              keyboardType: TextInputType.emailAddress,
                              decoration: InputDecoration(
                                hintText: 'loisbecket@gmail.com',
                                hintStyle: GoogleFonts.inter(
                                  color: Color(0xFF9CA3AF),
                                  fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                    mobile: 14.0, tablet: 15.0, desktop: 16.0, largeDesktop: 17.0),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0xFFE5E7EB),
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(ResponsiveUtils.getResponsiveBorderRadius(context,
                                    mobile: 10.0, tablet: 11.0, desktop: 12.0, largeDesktop: 13.0)),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0xFF3B82F6),
                                    width: 2.0,
                                  ),
                                  borderRadius: BorderRadius.circular(ResponsiveUtils.getResponsiveBorderRadius(context,
                                    mobile: 10.0, tablet: 11.0, desktop: 12.0, largeDesktop: 13.0)),
                                ),
                                filled: true,
                                fillColor: Colors.white,
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: ResponsiveUtils.getResponsiveSpacing(context,
                                    mobile: 14.0, tablet: 15.0, desktop: 16.0, largeDesktop: 17.0),
                                  vertical: ResponsiveUtils.getResponsiveSpacing(context,
                                    mobile: 14.0, tablet: 15.0, desktop: 16.0, largeDesktop: 17.0),
                                ),
                              ),
                              style: GoogleFonts.inter(
                                fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                  mobile: 14.0, tablet: 15.0, desktop: 16.0, largeDesktop: 17.0),
                                color: Colors.black,
                              ),
                              validator: _model.emailAddressTextControllerValidator.asValidator(context),
                            ),
                          
                            SizedBox(height: ResponsiveUtils.getResponsiveSpacing(context,
                              mobile: 12.0, tablet: 14.0, desktop: 16.0, largeDesktop: 18.0)),
                            
                            // Password Field
                            TextFormField(
                              controller: _model.passwordTextController,
                              focusNode: _model.passwordFocusNode,
                              autofillHints: [AutofillHints.password],
                              obscureText: !_model.passwordVisibility,
                              decoration: InputDecoration(
                                hintText: '********',
                                hintStyle: GoogleFonts.inter(
                                  color: Color(0xFF9CA3AF),
                                  fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                    mobile: 14.0, tablet: 15.0, desktop: 16.0, largeDesktop: 17.0),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0xFFE5E7EB),
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(ResponsiveUtils.getResponsiveBorderRadius(context,
                                    mobile: 10.0, tablet: 11.0, desktop: 12.0, largeDesktop: 13.0)),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0xFF3B82F6),
                                    width: 2.0,
                                  ),
                                  borderRadius: BorderRadius.circular(ResponsiveUtils.getResponsiveBorderRadius(context,
                                    mobile: 10.0, tablet: 11.0, desktop: 12.0, largeDesktop: 13.0)),
                                ),
                                filled: true,
                                fillColor: Colors.white,
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: ResponsiveUtils.getResponsiveSpacing(context,
                                    mobile: 14.0, tablet: 15.0, desktop: 16.0, largeDesktop: 17.0),
                                  vertical: ResponsiveUtils.getResponsiveSpacing(context,
                                    mobile: 14.0, tablet: 15.0, desktop: 16.0, largeDesktop: 17.0),
                                ),
                                suffixIcon: IconButton(
                                  onPressed: () => safeSetState(
                                    () => _model.passwordVisibility = !_model.passwordVisibility,
                                  ),
                                  icon: Icon(
                                    _model.passwordVisibility
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                    color: Color(0xFF6B7280),
                                    size: ResponsiveUtils.getResponsiveFontSize(context,
                                      mobile: 18.0, tablet: 19.0, desktop: 20.0, largeDesktop: 21.0),
                                  ),
                                ),
                              ),
                              style: GoogleFonts.inter(
                                fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                  mobile: 14.0, tablet: 15.0, desktop: 16.0, largeDesktop: 17.0),
                                color: Colors.black,
                              ),
                              validator: _model.passwordTextControllerValidator.asValidator(context),
                            ),
                          
                            SizedBox(height: ResponsiveUtils.getResponsiveSpacing(context,
                              mobile: 12.0, tablet: 14.0, desktop: 16.0, largeDesktop: 18.0)),
                            
                            // Remember me and Forgot Password
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Checkbox(
                                      value: false, // You can add this to your model
                                      onChanged: (value) {
                                        // Handle remember me
                                      },
                                      activeColor: Color(0xFF3B82F6),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(ResponsiveUtils.getResponsiveBorderRadius(context,
                                          mobile: 3.0, tablet: 3.5, desktop: 4.0, largeDesktop: 4.5)),
                                      ),
                                    ),
                                    Text(
                                      'Remember me',
                                      style: GoogleFonts.inter(
                                        fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                          mobile: 12.0, tablet: 13.0, desktop: 14.0, largeDesktop: 15.0),
                                        color: Color(0xFF374151),
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                                TextButton(
                                  onPressed: () {
                                    // Handle forgot password
                                  },
                                  child: Text(
                                    'Forgot Password?',
                                    style: GoogleFonts.inter(
                                      fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                        mobile: 12.0, tablet: 13.0, desktop: 14.0, largeDesktop: 15.0),
                                      color: Color(0xFF3B82F6),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            
                            SizedBox(height: ResponsiveUtils.getResponsiveSpacing(context,
                              mobile: 20.0, tablet: 22.0, desktop: 24.0, largeDesktop: 26.0)),
                            
                            // Log In Button
                            Container(
                              height: ResponsiveUtils.getResponsiveHeight(context,
                                mobile: 50.0, tablet: 53.0, desktop: 56.0, largeDesktop: 59.0),
                              child: ElevatedButton(
                                onPressed: () async {
                                  GoRouter.of(context).prepareAuthEvent();

                                  final user = await authManager.signInWithEmail(
                                    context,
                                    _model.emailAddressTextController.text,
                                    _model.passwordTextController.text,
                                  );
                                  if (user == null) {
                                    return;
                                  }

                                  if (valueOrDefault(currentUserDocument?.type, '') == 'user') {
                                    await AuditRecord.collection.doc().set(createAuditRecordData(
                                      id: currentUserReference,
                                      name: valueOrDefault(currentUserDocument?.fullname, ''),
                                      action: 'Log In',
                                      timestamp: getCurrentTimestamp,
                                    ));

                                    context.pushNamedAuth(NewdashboardWidget.routeName, context.mounted);
                                  }
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Color(0xFF3B82F6),
                                  foregroundColor: Colors.white,
                                  elevation: 0.0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(ResponsiveUtils.getResponsiveBorderRadius(context,
                                      mobile: 10.0, tablet: 11.0, desktop: 12.0, largeDesktop: 13.0)),
                                  ),
                                ),
                                child: Text(
                                  'Log In',
                                  style: GoogleFonts.inter(
                                    fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                      mobile: 14.0, tablet: 15.0, desktop: 16.0, largeDesktop: 17.0),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                            
                            SizedBox(height: ResponsiveUtils.getResponsiveSpacing(context,
                              mobile: 20.0, tablet: 22.0, desktop: 24.0, largeDesktop: 26.0)),
                            
                            // Sign Up Link
                            Center(
                              child: RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: 'Don\'t have an account? ',
                                      style: GoogleFonts.inter(
                                        fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                          mobile: 12.0, tablet: 13.0, desktop: 14.0, largeDesktop: 15.0),
                                        color: Color(0xFF6B7280),
                                      ),
                                    ),
                                    TextSpan(
                                      text: 'Sign Up',
                                      style: GoogleFonts.inter(
                                        fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                          mobile: 12.0, tablet: 13.0, desktop: 14.0, largeDesktop: 15.0),
                                        color: Color(0xFF3B82F6),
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
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Custom painter for dots pattern
class DotsPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.1)
      ..style = PaintingStyle.fill;

    const double dotSize = 2.0;
    const double spacing = 20.0;

    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), dotSize, paint);
      }
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
