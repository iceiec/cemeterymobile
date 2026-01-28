import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import '/utils/responsive_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math';
import 'signup_model.dart';
export 'signup_model.dart';

/// for log in sign up
class SignupWidget extends StatefulWidget {
  const SignupWidget({super.key});

  static String routeName = 'Signup';
  static String routePath = '/signup';

  @override
  State<SignupWidget> createState() => _SignupWidgetState();
}

class _SignupWidgetState extends State<SignupWidget> {
  late SignupModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SignupModel());

    _model.textController1 ??= TextEditingController();
    _model.textFieldFocusNode1 ??= FocusNode();

    _model.textController2 ??= TextEditingController();
    _model.textFieldFocusNode2 ??= FocusNode();

    _model.textController3 ??= TextEditingController();
    _model.textFieldFocusNode3 ??= FocusNode();

    _model.textController4 ??= TextEditingController();
    _model.textFieldFocusNode4 ??= FocusNode();

    _model.textController5 ??= TextEditingController();
    _model.textFieldFocusNode5 ??= FocusNode();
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
        backgroundColor: Color(0xFF1B5E20),
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            color: Color(0xFF1B5E20),
            image: DecorationImage(
              image: AssetImage('assets/images/star_pattern.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: Stack(
            children: [
              // Star pattern background
              Positioned.fill(
                child: CustomPaint(
                  painter: StarPatternPainter(),
                ),
              ),
              
              // Back arrow
              Positioned(
                top: 60.0,
                left: 24.0,
                child: GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Icon(
                    Icons.arrow_back_ios,
                    color: Colors.white,
                    size: 24.0,
                  ),
                ),
              ),
              
              // Main content
              ResponsiveContainer(
                maxWidth: ResponsiveUtils.getResponsiveMaxWidth(context),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    // Title Section
                    Container(
                      width: double.infinity,
                      padding: ResponsiveUtils.getResponsivePaddingDirectional(context,
                        mobile: EdgeInsetsDirectional.fromSTEB(16.0, 80.0, 16.0, 30.0),
                        tablet: EdgeInsetsDirectional.fromSTEB(24.0, 100.0, 24.0, 35.0),
                        desktop: EdgeInsetsDirectional.fromSTEB(32.0, 120.0, 32.0, 40.0),
                        largeDesktop: EdgeInsetsDirectional.fromSTEB(40.0, 140.0, 40.0, 45.0),
                      ),
                      child: Column(
                        children: [
                          Text(
                            'Sign Up',
                            style: GoogleFonts.inter(
                              fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                mobile: 28.0, tablet: 32.0, desktop: 36.0, largeDesktop: 40.0),
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: ResponsiveUtils.getResponsiveSpacing(context,
                            mobile: 6.0, tablet: 7.0, desktop: 8.0, largeDesktop: 9.0)),
                          Text(
                            'Already have an account? ',
                            style: GoogleFonts.inter(
                              fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                mobile: 14.0, tablet: 15.0, desktop: 16.0, largeDesktop: 17.0),
                              color: Colors.white.withOpacity(0.9),
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              context.pushNamed(LoginSignupPageWidget.routeName);
                            },
                            child: Text(
                              'Log In',
                              style: GoogleFonts.inter(
                                fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                  mobile: 14.0, tablet: 15.0, desktop: 16.0, largeDesktop: 17.0),
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  
                    // Signup Form Card - Filled
                    Expanded(
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(ResponsiveUtils.getResponsiveBorderRadius(context,
                              mobile: 20.0, tablet: 22.0, desktop: 24.0, largeDesktop: 26.0)),
                            topRight: Radius.circular(ResponsiveUtils.getResponsiveBorderRadius(context,
                              mobile: 20.0, tablet: 22.0, desktop: 24.0, largeDesktop: 26.0)),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Color(0x15000000),
                              blurRadius: ResponsiveUtils.getResponsiveSpacing(context,
                                mobile: 20.0, tablet: 22.0, desktop: 24.0, largeDesktop: 26.0),
                              offset: Offset(0.0, ResponsiveUtils.getResponsiveSpacing(context,
                                mobile: 10.0, tablet: 11.0, desktop: 12.0, largeDesktop: 13.0)),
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
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                
                                // Signup Form
                                Form(
                                  key: _model.formKey,
                                  autovalidateMode: AutovalidateMode.onUserInteraction,
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                // Full Name Field
                                Container(
                                  margin: EdgeInsets.only(bottom: ResponsiveUtils.getResponsiveSpacing(context,
                                    mobile: 16.0, tablet: 18.0, desktop: 20.0, largeDesktop: 22.0)),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Full Name',
                                        style: GoogleFonts.inter(
                                          fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                            mobile: 12.0, tablet: 13.0, desktop: 14.0, largeDesktop: 15.0),
                                          color: Color(0xFF424242),
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      SizedBox(height: ResponsiveUtils.getResponsiveSpacing(context,
                                        mobile: 6.0, tablet: 7.0, desktop: 8.0, largeDesktop: 9.0)),
                                      TextFormField(
                                        controller: _model.textController1,
                                        focusNode: _model.textFieldFocusNode1,
                                        autofocus: false,
                                        textInputAction: TextInputAction.next,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          hintText: 'Juan Dela Cruz',
                                          hintStyle: GoogleFonts.inter(
                                            fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                              mobile: 14.0, tablet: 15.0, desktop: 16.0, largeDesktop: 17.0),
                                            color: Color(0xFF9E9E9E),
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
                                          fontWeight: FontWeight.w500,
                                        ),
                                        cursorColor: Color(0xFF1B5E20),
                                        validator: _model.textController1Validator.asValidator(context),
                                      ),
                                    ],
                                  ),
                                ),
                                      
                                // Email Field
                                Container(
                                  margin: EdgeInsets.only(bottom: ResponsiveUtils.getResponsiveSpacing(context,
                                    mobile: 16.0, tablet: 18.0, desktop: 20.0, largeDesktop: 22.0)),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Email',
                                        style: GoogleFonts.inter(
                                          fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                            mobile: 12.0, tablet: 13.0, desktop: 14.0, largeDesktop: 15.0),
                                          color: Color(0xFF424242),
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      SizedBox(height: ResponsiveUtils.getResponsiveSpacing(context,
                                        mobile: 6.0, tablet: 7.0, desktop: 8.0, largeDesktop: 9.0)),
                                      TextFormField(
                                        controller: _model.textController3,
                                        focusNode: _model.textFieldFocusNode3,
                                        autofocus: false,
                                        textInputAction: TextInputAction.next,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          hintText: 'juandelacruz@gmail.com',
                                          hintStyle: GoogleFonts.inter(
                                            fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                              mobile: 14.0, tablet: 15.0, desktop: 16.0, largeDesktop: 17.0),
                                            color: Color(0xFF9E9E9E),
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
                                          fontWeight: FontWeight.w500,
                                        ),
                                        keyboardType: TextInputType.emailAddress,
                                        cursorColor: Color(0xFF1B5E20),
                                        validator: _model.textController3Validator.asValidator(context),
                                      ),
                                    ],
                                  ),
                                ),
                                      
                                // Mobile Number Field
                                Container(
                                  margin: EdgeInsets.only(bottom: ResponsiveUtils.getResponsiveSpacing(context,
                                    mobile: 16.0, tablet: 18.0, desktop: 20.0, largeDesktop: 22.0)),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Mobile Number',
                                        style: GoogleFonts.inter(
                                          fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                            mobile: 12.0, tablet: 13.0, desktop: 14.0, largeDesktop: 15.0),
                                          color: Color(0xFF424242),
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      SizedBox(height: ResponsiveUtils.getResponsiveSpacing(context,
                                        mobile: 6.0, tablet: 7.0, desktop: 8.0, largeDesktop: 9.0)),
                                      TextFormField(
                                        controller: _model.textController2,
                                        focusNode: _model.textFieldFocusNode2,
                                        autofocus: false,
                                        textInputAction: TextInputAction.next,
                                        obscureText: false,
                                        maxLength: 11,
                                        inputFormatters: [
                                          FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                                          LengthLimitingTextInputFormatter(11),
                                        ],
                                        decoration: InputDecoration(
                                          hintText: '09123456789',
                                          hintStyle: GoogleFonts.inter(
                                            fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                              mobile: 14.0, tablet: 15.0, desktop: 16.0, largeDesktop: 17.0),
                                            color: Color(0xFF9E9E9E),
                                            fontWeight: FontWeight.w400,
                                          ),
                                          counterText: '', // Hide character counter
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
                                          fontWeight: FontWeight.w500,
                                        ),
                                        keyboardType: TextInputType.phone,
                                        cursorColor: Color(0xFF1B5E20),
                                        validator: _model.textController2Validator.asValidator(context),
                                      ),
                                    ],
                                  ),
                                ),
                                      
                                // Password Field
                                Container(
                                  margin: EdgeInsets.only(bottom: ResponsiveUtils.getResponsiveSpacing(context,
                                    mobile: 24.0, tablet: 28.0, desktop: 32.0, largeDesktop: 36.0)),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Password',
                                        style: GoogleFonts.inter(
                                          fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                            mobile: 12.0, tablet: 13.0, desktop: 14.0, largeDesktop: 15.0),
                                          color: Color(0xFF424242),
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      SizedBox(height: ResponsiveUtils.getResponsiveSpacing(context,
                                        mobile: 6.0, tablet: 7.0, desktop: 8.0, largeDesktop: 9.0)),
                                      TextFormField(
                                        controller: _model.textController5,
                                        focusNode: _model.textFieldFocusNode5,
                                        autofocus: false,
                                        textInputAction: TextInputAction.done,
                                        obscureText: !_model.passwordVisibility,
                                        decoration: InputDecoration(
                                          hintText: '********',
                                          hintStyle: GoogleFonts.inter(
                                            fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                              mobile: 14.0, tablet: 15.0, desktop: 16.0, largeDesktop: 17.0),
                                            color: Color(0xFF9E9E9E),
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
                                          fontWeight: FontWeight.w500,
                                        ),
                                        cursorColor: Color(0xFF1B5E20),
                                        validator: _model.textController5Validator.asValidator(context),
                                      ),
                                    ],
                                  ),
                                ),
                                      
                                // Terms & Conditions
                                Container(
                                  margin: EdgeInsets.only(
                                    bottom: ResponsiveUtils.getResponsiveSpacing(context,
                                      mobile: 16.0, tablet: 18.0, desktop: 20.0, largeDesktop: 22.0),
                                  ),
                                  alignment: Alignment.centerLeft,
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Checkbox(
                                        value: _model.termsAccepted,
                                        onChanged: (value) => safeSetState(() {
                                          _model.termsAccepted = value ?? false;
                                        }),
                                        activeColor: Color(0xFF1B5E20),
                                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                      ),
                                      Expanded(
                                        child: Wrap(
                                          crossAxisAlignment: WrapCrossAlignment.center,
                                          children: [
                                            Text(
                                              'I agree to the ',
                                              style: GoogleFonts.inter(
                                                fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                                  mobile: 12.0, tablet: 13.0, desktop: 14.0, largeDesktop: 15.0),
                                                color: Color(0xFF424242),
                                              ),
                                            ),
                                            GestureDetector(
                                              onTap: () async {
                                                await showDialog(
                                                  context: context,
                                                  builder: (context) {
                                                    return AlertDialog(
                                                      title: Text(
                                                        'Terms & Conditions',
                                                        style: GoogleFonts.inter(
                                                          fontWeight: FontWeight.w600,
                                                        ),
                                                      ),
                                                      content: SingleChildScrollView(
                                                        child: Text(
                                                          'By creating an account, you agree to the processing of your personal information for account management and cemetery service transactions. You consent to receive service-related communications. Please review our Privacy Policy for details on how we collect, use, and protect your data.',
                                                          style: GoogleFonts.inter(),
                                                        ),
                                                      ),
                                                      actions: [
                                                        TextButton(
                                                          onPressed: () => Navigator.of(context).pop(),
                                                          child: Text('Close'),
                                                        ),
                                                      ],
                                                    );
                                                  },
                                                );
                                              },
                                              child: Text(
                                                'Terms & Conditions',
                                                style: GoogleFonts.inter(
                                                  fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                                    mobile: 12.0, tablet: 13.0, desktop: 14.0, largeDesktop: 15.0),
                                                  color: Color(0xFF1B5E20),
                                                  decoration: TextDecoration.underline,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                            Text(
                                              '.',
                                              style: GoogleFonts.inter(
                                                fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                                  mobile: 12.0, tablet: 13.0, desktop: 14.0, largeDesktop: 15.0),
                                                color: Color(0xFF424242),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                
                                // Sign Up Button
                                Container(
                                  width: double.infinity,
                                  height: ResponsiveUtils.getResponsiveHeight(context,
                                    mobile: 50.0, tablet: 53.0, desktop: 56.0, largeDesktop: 59.0),
                                  child: ElevatedButton(
                                    onPressed: () async {
                                      // Validate form before attempting signup
                                      if (!_model.formKey.currentState!.validate()) {
                                        return;
                                      }

                                      // Validate Terms & Conditions acceptance
                                      if (!_model.termsAccepted) {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              'Please agree to the Terms & Conditions to continue.',
                                              style: GoogleFonts.inter(
                                                color: Colors.white,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            backgroundColor: Color(0xFFE65100),
                                            behavior: SnackBarBehavior.floating,
                                          ),
                                        );
                                        return;
                                      }

                                      // Check if email already exists in database
                                      final emailExists = await _model.isEmailAlreadyExists(_model.textController3.text);
                                      if (emailExists) {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              'This email is already registered. Please use a different email.',
                                              style: GoogleFonts.inter(
                                                color: Colors.white,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            backgroundColor: Color(0xFFE65100),
                                            behavior: SnackBarBehavior.floating,
                                          ),
                                        );
                                        return;
                                      }

                                      GoRouter.of(context).prepareAuthEvent();

                                      final user = await authManager.createAccountWithEmail(
                                        context,
                                        _model.textController3.text, // Email
                                        _model.textController5.text, // Password
                                      );
                                      if (user == null) {
                                        return;
                                      }

                                      // Send email verification
                                      await authManager.sendEmailVerification();

                                      // Create user document in Firestore
                                      await UsersRecord.collection.doc(user.uid).set(createUsersRecordData(
                                        email: _model.textController3.text,
                                        fullname: _model.textController1.text,
                                        phoneNumber: _model.textController2.text,
                                        displayName: _model.textController1.text,
                                        createdTime: getCurrentTimestamp,
                                        uid: user.uid,
                                        type: 'user',
                                      ));

                                      // Log the signup action
                                      await AuditRecord.collection.doc().set(createAuditRecordData(
                                        id: currentUserReference,
                                        name: _model.textController1.text,
                                        action: 'Account Created - Email Verification Sent',
                                        timestamp: getCurrentTimestamp,
                                      ));

                                      // Show success message
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'Account created! Please check your email for verification link.',
                                            style: GoogleFonts.inter(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          backgroundColor: Color(0xFF4CAF50),
                                          behavior: SnackBarBehavior.floating,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(ResponsiveUtils.getResponsiveBorderRadius(context,
                                              mobile: 10.0, tablet: 11.0, desktop: 12.0, largeDesktop: 13.0)),
                                          ),
                                          duration: Duration(seconds: 5),
                                        ),
                                      );

                                      // Navigate to email verification page
                                      context.pushNamedAuth(VerificationResponseWidget.routeName, context.mounted);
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
                                      'Sign Up',
                                      style: GoogleFonts.inter(
                                        fontSize: ResponsiveUtils.getResponsiveFontSize(context,
                                          mobile: 14.0, tablet: 15.0, desktop: 16.0, largeDesktop: 17.0),
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                                    ],
                                  ),
                                ),
                                
                                // Or Divider Section
                                Container(
                                  width: double.infinity,
                                  margin: EdgeInsetsDirectional.fromSTEB(0.0, 32.0, 0.0, 0.0),
                                  child: Column(
                                    children: [
                                      // Divider
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Divider(
                                              color: Color(0xFFE0E0E0),
                                              thickness: 1.0,
                                            ),
                                          ),
                                          Padding(
                                            padding: EdgeInsets.symmetric(horizontal: 20.0),
                                            child: Text(
                                              '',
                                              style: GoogleFonts.inter(
                                                fontSize: 16.0,
                                                color: Color(0xFF757575),
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Divider(
                                              color: Color(0xFFE0E0E0),
                                              thickness: 1.0,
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

class StarPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.1)
      ..style = PaintingStyle.fill;

    // Draw scattered white dots to simulate stars
    final random = Random(42); // Fixed seed for consistent pattern
    for (int i = 0; i < 50; i++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height;
      final radius = random.nextDouble() * 2 + 1;
      
      canvas.drawCircle(
        Offset(x, y),
        radius,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

