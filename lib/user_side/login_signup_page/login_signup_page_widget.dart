import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:ui';
import 'dart:math';
import '/index.dart';
import '/utils/responsive_utils.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'login_signup_page_model.dart';
export 'login_signup_page_model.dart';

/// for log in sign up
class LoginSignupPageWidget extends StatefulWidget {
  const LoginSignupPageWidget({super.key});

  static String routeName = 'LoginSignupPage';
  static String routePath = '/loginSignupPage';

  @override
  State<LoginSignupPageWidget> createState() => _LoginSignupPageWidgetState();
}

class _LoginSignupPageWidgetState extends State<LoginSignupPageWidget> {
  late LoginSignupPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LoginSignupPageModel());

    _model.emailTextController ??= TextEditingController();
    _model.textFieldFocusNode1 ??= FocusNode();

    _model.passwordTextController ??= TextEditingController();
    _model.textFieldFocusNode2 ??= FocusNode();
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
                Color(0xFF1B5E20), // Dark green at top
                Color(0xFF2E7D32), // Medium green in middle
                Color(0xFF388E3C), // Lighter green at bottom
              ],
              stops: [0.0, 0.6, 1.0],
            ),
            // Removed missing grid_pattern.png asset
          ),
          child: Stack(
            children: [
              // Grid pattern overlay
              Positioned.fill(
                child: CustomPaint(
                  painter: GridPatternPainter(),
                ),
              ),
              // White dots overlay
              Positioned.fill(
                child: CustomPaint(
                  painter: DotsPatternPainter(),
                ),
              ),
              
              // Main Content
              ResponsiveContainer(
                maxWidth: ResponsiveUtils.getResponsiveMaxWidth(context),
                child: Column(
                  children: [
                    // Header Section (Responsive height)
                    Container(
                      height: ResponsiveUtils.isMobile(context) 
                        ? MediaQuery.of(context).size.height * 0.35
                        : MediaQuery.of(context).size.height * 0.4,
                      width: double.infinity,
                      padding: ResponsiveUtils.getResponsivePaddingDirectional(context,
                        mobile: EdgeInsetsDirectional.fromSTEB(16.0, 50.0, 16.0, 30.0),
                        tablet: EdgeInsetsDirectional.fromSTEB(24.0, 60.0, 24.0, 40.0),
                        desktop: EdgeInsetsDirectional.fromSTEB(32.0, 70.0, 32.0, 50.0),
                        largeDesktop: EdgeInsetsDirectional.fromSTEB(40.0, 80.0, 40.0, 60.0),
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
                                    mobile: 8.0, tablet: 9.0, desktop: 10.0, largeDesktop: 12.0),
                                  offset: Offset(0.0, ResponsiveUtils.getResponsiveSpacing(context,
                                    mobile: 4.0, tablet: 4.5, desktop: 5.0, largeDesktop: 6.0)),
                                ),
                              ],
                            ),
                            child: Icon(
                              Icons.shield_outlined,
                              size: ResponsiveUtils.getResponsiveFontSize(context,
                                mobile: 30.0, tablet: 35.0, desktop: 40.0, largeDesktop: 45.0),
                              color: Color(0xFF1B5E20),
                            ),
                          ),
                          SizedBox(height: ResponsiveUtils.getResponsiveSpacing(context,
                            mobile: 20.0, tablet: 22.0, desktop: 24.0, largeDesktop: 26.0)),
                          // Main Title
                          Text(
                            'Sign in to your\nAccount',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(
                              fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                mobile: 24.0, tablet: 26.0, desktop: 28.0, largeDesktop: 30.0),
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              height: 1.2,
                            ),
                          ),
                          SizedBox(height: ResponsiveUtils.getResponsiveSpacing(context,
                            mobile: 8.0, tablet: 10.0, desktop: 12.0, largeDesktop: 14.0)),
                          // Subtitle
                          Text(
                            'Enter your email and password to log in',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(
                              fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                mobile: 14.0, tablet: 15.0, desktop: 16.0, largeDesktop: 17.0),
                              color: Colors.white.withOpacity(0.9),
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                  
                    // Login Card (Bottom 60% of screen)
                    Expanded(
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
                          padding: ResponsiveUtils.getResponsivePadding(context,
                            mobile: 20.0,
                            tablet: 26.0,
                            desktop: 32.0,
                            largeDesktop: 38.0,
                          ),
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                            
                            // Login Form
                            Form(
                              key: _model.formKey,
                              autovalidateMode: AutovalidateMode.onUserInteraction,
                              child: Column(
                                children: [
                                // Email Field
                                Container(
                                  margin: EdgeInsets.only(bottom: ResponsiveUtils.getResponsiveSpacing(context,
                                    mobile: 12.0, tablet: 14.0, desktop: 16.0, largeDesktop: 18.0)),
                                  child: TextFormField(
                                    controller: _model.emailTextController,
                                    focusNode: _model.textFieldFocusNode1,
                                    autofocus: false,
                                    autofillHints: [AutofillHints.email],
                                    textInputAction: TextInputAction.next,
                                    obscureText: false,
                                    decoration: InputDecoration(
                                      hintText: 'juandelacruz@gmail.com',
                                      hintStyle: GoogleFonts.inter(
                                        fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                          mobile: 14.0, tablet: 15.0, desktop: 16.0, largeDesktop: 17.0),
                                        color: Color(0xFF424242),
                                        fontWeight: FontWeight.w400,
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: Color(0xFFE0E0E0),
                                          width: 1.0,
                                        ),
                                        borderRadius: BorderRadius.circular(ResponsiveUtils.getResponsiveBorderRadius(context,
                                          mobile: 10.0, tablet: 11.0, desktop: 12.0, largeDesktop: 13.0)),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: Color(0xFF1B5E20),
                                          width: 1.0,
                                        ),
                                        borderRadius: BorderRadius.circular(ResponsiveUtils.getResponsiveBorderRadius(context,
                                          mobile: 10.0, tablet: 11.0, desktop: 12.0, largeDesktop: 13.0)),
                                      ),
                                      errorBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: Color(0xFFD32F2F),
                                          width: 1.0,
                                        ),
                                        borderRadius: BorderRadius.circular(ResponsiveUtils.getResponsiveBorderRadius(context,
                                          mobile: 10.0, tablet: 11.0, desktop: 12.0, largeDesktop: 13.0)),
                                      ),
                                      focusedErrorBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: Color(0xFFD32F2F),
                                          width: 1.0,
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
                                      color: Color(0xFF424242),
                                      fontWeight: FontWeight.w400,
                                    ),
                                    keyboardType: TextInputType.emailAddress,
                                    cursorColor: Color(0xFF1B5E20),
                                    validator: _model.emailTextControllerValidator.asValidator(context),
                                  ),
                                ),
                                  
                                // Password Field
                                Container(
                                  margin: EdgeInsets.only(bottom: ResponsiveUtils.getResponsiveSpacing(context,
                                    mobile: 12.0, tablet: 14.0, desktop: 16.0, largeDesktop: 18.0)),
                                  child: TextFormField(
                                    controller: _model.passwordTextController,
                                    focusNode: _model.textFieldFocusNode2,
                                    autofocus: false,
                                    autofillHints: [AutofillHints.password],
                                    textInputAction: TextInputAction.done,
                                    obscureText: !_model.passwordVisibility,
                                    decoration: InputDecoration(
                                      hintText: '********',
                                      hintStyle: GoogleFonts.inter(
                                        fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                          mobile: 14.0, tablet: 15.0, desktop: 16.0, largeDesktop: 17.0),
                                        color: Color(0xFF424242),
                                        fontWeight: FontWeight.w400,
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: Color(0xFFE0E0E0),
                                          width: 1.0,
                                        ),
                                        borderRadius: BorderRadius.circular(ResponsiveUtils.getResponsiveBorderRadius(context,
                                          mobile: 10.0, tablet: 11.0, desktop: 12.0, largeDesktop: 13.0)),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: Color(0xFF1B5E20),
                                          width: 1.0,
                                        ),
                                        borderRadius: BorderRadius.circular(ResponsiveUtils.getResponsiveBorderRadius(context,
                                          mobile: 10.0, tablet: 11.0, desktop: 12.0, largeDesktop: 13.0)),
                                      ),
                                      errorBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: Color(0xFFD32F2F),
                                          width: 1.0,
                                        ),
                                        borderRadius: BorderRadius.circular(ResponsiveUtils.getResponsiveBorderRadius(context,
                                          mobile: 10.0, tablet: 11.0, desktop: 12.0, largeDesktop: 13.0)),
                                      ),
                                      focusedErrorBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: Color(0xFFD32F2F),
                                          width: 1.0,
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
                                      suffixIcon: InkWell(
                                        onTap: () => safeSetState(
                                          () => _model.passwordVisibility = !_model.passwordVisibility,
                                        ),
                                        focusNode: FocusNode(skipTraversal: true),
                                        child: Icon(
                                          _model.passwordVisibility
                                              ? Icons.visibility_rounded
                                              : Icons.visibility_off_rounded,
                                          size: ResponsiveUtils.getResponsiveFontSize(context,
                                            mobile: 18.0, tablet: 19.0, desktop: 20.0, largeDesktop: 21.0),
                                          color: Color(0xFF757575),
                                        ),
                                      ),
                                    ),
                                    style: GoogleFonts.inter(
                                      fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                        mobile: 14.0, tablet: 15.0, desktop: 16.0, largeDesktop: 17.0),
                                      color: Color(0xFF424242),
                                      fontWeight: FontWeight.w400,
                                    ),
                                    cursorColor: Color(0xFF1B5E20),
                                    validator: _model.passwordTextControllerValidator.asValidator(context),
                                  ),
                                ),
                                  
                                // Forgot Password
                                Container(
                                  width: double.infinity,
                                  margin: EdgeInsets.only(bottom: ResponsiveUtils.getResponsiveSpacing(context,
                                    mobile: 20.0, tablet: 22.0, desktop: 24.0, largeDesktop: 26.0)),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      InkWell(
                                        onTap: () async {
                                          context.pushNamed(ForgotpasswordWidget.routeName);
                                        },
                                        child: Text(
                                          'Forgot Password?',
                                          style: GoogleFonts.inter(
                                            fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                              mobile: 12.0, tablet: 13.0, desktop: 14.0, largeDesktop: 15.0),
                                            fontWeight: FontWeight.w500,
                                            color: Color(0xFF1B5E20),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                
                                // Log In Button
                                Container(
                                  width: double.infinity,
                                  height: ResponsiveUtils.getResponsiveHeight(context,
                                    mobile: 50.0, tablet: 53.0, desktop: 56.0, largeDesktop: 59.0),
                                  child: ElevatedButton(
                                    onPressed: () async {
                                      // Validate form before attempting login
                                      if (!_model.formKey.currentState!.validate()) {
                                        return;
                                      }

                                      GoRouter.of(context).prepareAuthEvent();

                                      final user = await authManager.signInWithEmail(
                                        context,
                                        _model.emailTextController.text,
                                        _model.passwordTextController.text,
                                      );
                                      if (user == null) {
                                        return;
                                      }

                                      // Check if email is verified
                                      if (!user.emailVerified) {
                                        // Sign out the user
                                        await authManager.signOut();
                                        
                                        // Show error message with option to resend verification
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              'Please verify your email before signing in. Check your inbox for the verification link.',
                                              style: GoogleFonts.inter(
                                                color: Colors.white,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            backgroundColor: Color(0xFFE65100),
                                            behavior: SnackBarBehavior.floating,
                                            duration: Duration(seconds: 5),
                                            action: SnackBarAction(
                                              label: 'Resend',
                                              textColor: Colors.white,
                                              onPressed: () async {
                                                // Sign in again temporarily to send verification
                                                final tempUser = await authManager.signInWithEmail(
                                                  context,
                                                  _model.emailTextController.text,
                                                  _model.passwordTextController.text,
                                                );
                                                if (tempUser != null) {
                                                  await authManager.sendEmailVerification();
                                                  await authManager.signOut();
                                                  
                                                  ScaffoldMessenger.of(context).showSnackBar(
                                                    SnackBar(
                                                      content: Text(
                                                        'Verification email sent! Please check your inbox.',
                                                        style: GoogleFonts.inter(
                                                          color: Colors.white,
                                                          fontWeight: FontWeight.w500,
                                                        ),
                                                      ),
                                                      backgroundColor: Color(0xFF4CAF50),
                                                      behavior: SnackBarBehavior.floating,
                                                    ),
                                                  );
                                                }
                                              },
                                            ),
                                          ),
                                        );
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
                                      backgroundColor: Color(0xFF1B5E20),
                                      foregroundColor: Colors.white,
                                      elevation: 0.0,
                                      shadowColor: Colors.transparent,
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
                                
                                // Sign Up Section
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      'Don\'t have an account? ',
                                      style: GoogleFonts.inter(
                                        fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                          mobile: 12.0, tablet: 13.0, desktop: 14.0, largeDesktop: 15.0),
                                        color: Color(0xFF757575),
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () async {
                                        context.pushNamed(SignupWidget.routeName);
                                      },
                                      child: Text(
                                        'Sign Up',
                                        style: GoogleFonts.inter(
                                          fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                            mobile: 12.0, tablet: 13.0, desktop: 14.0, largeDesktop: 15.0),
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFF1B5E20),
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
                      ),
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
}

// Custom painter for grid pattern
class GridPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.1)
      ..strokeWidth = 1.0;

    // Draw vertical lines
    for (double x = 0; x < size.width; x += 30) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        paint,
      );
    }

    // Draw horizontal lines
    for (double y = 0; y < size.height; y += 30) {
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

// Custom painter for dots pattern
class DotsPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.3)
      ..style = PaintingStyle.fill;

    // Draw random dots
    final random = Random(42); // Fixed seed for consistent pattern
    for (int i = 0; i < 50; i++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height;
      final radius = random.nextDouble() * 2 + 1;
      
      canvas.drawCircle(Offset(x, y), radius, paint);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
