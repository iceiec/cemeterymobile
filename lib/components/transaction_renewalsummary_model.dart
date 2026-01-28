import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'transaction_renewalsummary_widget.dart'
    show TransactionRenewalsummaryWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';

class TransactionRenewalsummaryModel
    extends FlutterFlowModel<TransactionRenewalsummaryWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for Checkbox widget.
  bool? checkboxValue;

  // State field to track if user has attempted to proceed without checking
  bool? hasAttemptedProceed;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
