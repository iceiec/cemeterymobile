import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'signup_widget.dart' show SignupWidget;
import 'package:flutter/material.dart';
import '/backend/backend.dart';

class SignupModel extends FlutterFlowModel<SignupWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Terms & Conditions acceptance state
  bool termsAccepted = false;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1; // Full Name
  String? Function(BuildContext, String?)? textController1Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2; // Contact Number
  String? Function(BuildContext, String?)? textController2Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode3;
  TextEditingController? textController3; // Email
  String? Function(BuildContext, String?)? textController3Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode4;
  TextEditingController? textController4; // Address
  String? Function(BuildContext, String?)? textController4Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode5;
  TextEditingController? textController5; // Password
  late bool passwordVisibility;
  String? Function(BuildContext, String?)? textController5Validator;

  /// Full Name validation function
  String? _fullNameValidator(BuildContext context, String? value) {
    if (value == null || value.isEmpty) {
      return 'Full name is required';
    }
    
    // Check if it's a single word (no spaces)
    final trimmedValue = value.trim();
    if (!trimmedValue.contains(' ')) {
      return 'Please enter your full name (at least first name and last name)';
    }
    
    // Check if it has at least 2 words
    final words = trimmedValue.split(' ').where((word) => word.isNotEmpty).toList();
    if (words.length < 2) {
      return 'Please enter your full name (at least first name and last name)';
    }
    
    return null;
  }

  /// Contact Number validation function
  String? _contactValidator(BuildContext context, String? value) {
    if (value == null || value.isEmpty) {
      return 'Contact number is required';
    }
    
    final trimmedValue = value.trim();
    
    // Check if it starts with '09'
    if (!trimmedValue.startsWith('09')) {
      return 'Mobile number must start with 09';
    }
    
    // Check if it's exactly 11 digits
    if (trimmedValue.length != 11) {
      return 'Mobile number must be exactly 11 digits';
    }
    
    // Check if all characters are digits
    if (!RegExp(r'^[0-9]+$').hasMatch(trimmedValue)) {
      return 'Mobile number must contain only digits';
    }
    
    return null;
  }

  /// Email validation function
  String? _emailValidator(BuildContext context, String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    
    final trimmedValue = value.trim();
    
    // Standard email regex pattern for legitimate email addresses
    const emailRegex = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
    
    if (!RegExp(emailRegex).hasMatch(trimmedValue)) {
      return 'Please enter a valid email address';
    }
    
    return null;
  }

  /// Address validation function
  String? _addressValidator(BuildContext context, String? value) {
    if (value == null || value.isEmpty) {
      return 'Address is required';
    }
    if (value.length < 10) {
      return 'Please enter a complete address';
    }
    return null;
  }

  /// Password validation function
  String? _passwordValidator(BuildContext context, String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    
    // Check minimum length of 8 characters
    if (value.length < 8) {
      return 'Password must be at least 8 characters long';
    }
    
    // Check if password contains at least one number
    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return 'Password must contain at least one number';
    }
    
    return null;
  }

  /// Check if email already exists in database
  Future<bool> isEmailAlreadyExists(String email) async {
    try {
      final users = await queryUsersRecordOnce(
        queryBuilder: (usersRecord) => usersRecord.where('email', isEqualTo: email),
        limit: 1,
      );
      return users.isNotEmpty;
    } catch (e) {
      // If there's an error checking the database, assume email doesn't exist
      // to avoid blocking valid signups due to database issues
      return false;
    }
  }


  @override
  void initState(BuildContext context) {
    passwordVisibility = false;
    // Set up validators
    textController1Validator = _fullNameValidator;
    textController2Validator = _contactValidator;
    textController3Validator = _emailValidator;
    textController4Validator = _addressValidator;
    textController5Validator = _passwordValidator;
  }

  @override
  void dispose() {
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldFocusNode2?.dispose();
    textController2?.dispose();

    textFieldFocusNode3?.dispose();
    textController3?.dispose();

    textFieldFocusNode4?.dispose();
    textController4?.dispose();

    textFieldFocusNode5?.dispose();
    textController5?.dispose();
  }
}
