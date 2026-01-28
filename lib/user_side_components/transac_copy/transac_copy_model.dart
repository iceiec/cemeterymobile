import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_radio_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/index.dart';
import 'transac_copy_widget.dart' show TransacCopyWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';

class TransacCopyModel extends FlutterFlowModel<TransacCopyWidget> {
  ///  Local state fields for this component.

  ContractRecord? contract;

  TransactionsRecord? transac;

  ///  State fields for stateful widgets in this component.

  // State field(s) for street widget.
  FocusNode? streetFocusNode;
  TextEditingController? streetTextController;
  String? Function(BuildContext, String?)? streetTextControllerValidator;
  // State field(s) for blklotlocation widget.
  FocusNode? blklotlocationFocusNode;
  TextEditingController? blklotlocationTextController;
  String? Function(BuildContext, String?)?
      blklotlocationTextControllerValidator;
  // State field(s) for nitchelocation widget.
  FocusNode? nitchelocationFocusNode;
  TextEditingController? nitchelocationTextController;
  String? Function(BuildContext, String?)?
      nitchelocationTextControllerValidator;
  // State field(s) for RadioButton widget.
  FormFieldController<String>? radioButtonValueController;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  ContractRecord? get;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    streetFocusNode?.dispose();
    streetTextController?.dispose();

    blklotlocationFocusNode?.dispose();
    blklotlocationTextController?.dispose();

    nitchelocationFocusNode?.dispose();
    nitchelocationTextController?.dispose();
  }

  /// Additional helper methods.
  String? get radioButtonValue => radioButtonValueController?.value;
}
